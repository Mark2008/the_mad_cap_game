extends Node2D
class_name Field


@onready var ground_lyr: TileMapLayer = $GroundLyr
@onready var occupy_hint_lyr: TileMapLayer = $OccupyHintLyr
@onready var attack_hint_lyr: TileMapLayer = $AttackHintLyr


const dd := [
	Vector2i(0, -1),
	Vector2i(1, -1),
	Vector2i(-1, 0),
	Vector2i(1, 0),
	Vector2i(-1, 1),
	Vector2i(0, 1),
]

const dd_ex := [
	Vector2i(0, -1),
	Vector2i(1, -1),
	Vector2i(-1, 0),
	Vector2i.ZERO,
	Vector2i(1, 0),
	Vector2i(-1, 1),
	Vector2i(0, 1),
]

var data: Dictionary[Vector2i, FieldEntry] = {}


func _ready() -> void:
	clear()
	TurnSys.real_game_over.connect(clear)

func clear():
	ground_lyr.clear()
	occupy_hint_lyr.clear()
	attack_hint_lyr.clear()

func _process(delta: float) -> void:
	if not TurnSys.is_running():
		process_drag_start()

func process_drag_start():
	if InputManager.just_pressed("MLB"):
		var off := global_to_offset(get_global_mouse_position())
		var e := get_entry(off)
		if e and e.node:
			for c in e.node.get_children():
				if is_instance_of(c, DragCmp):
					(c as DragCmp).drag_start_f()

## TODO Entry가 복잡해짐에따라 그냥 get에서도 자동 생성하는 미친 코드 도래. 따라서 사용하지 않는 entry에 대하여 GC필요

# tile internal data operation
func is_occupied(c: Vector2i) -> bool:
	if not data.has(c):
		return false

	var e := data[c]
	return e.occupy != FieldEntry.Occupy.Blank

func get_entry(c: Vector2i) -> FieldEntry:
	if not data.has(c):
		var e := FieldEntry.new()
		data[c] = e
		return e
	return data[c]

# func pop_entry(c: Vector2i) -> FieldEntry:
# 	if not data.has(c):
# 		return null
# 	var e := data[c]
# 	data.erase(c)
# 	return e

func update(c: Vector2i):
	if not data.has(c):
		occupy_hint_lyr.erase_cell(c)
		return

	var e := data[c]
	match e.occupy:
		FieldEntry.Occupy.Blank:
			occupy_hint_lyr.erase_cell(c)
		FieldEntry.Occupy.Ally, FieldEntry.Occupy.Topnii:
			occupy_hint_lyr.set_cell(c, 1, Vector2i(0, 0))
		FieldEntry.Occupy.Foe:
			occupy_hint_lyr.set_cell(c, 1, Vector2i(1, 0))

	match e.attack_hint:
		FieldEntry.AttackHint.Blank:
			attack_hint_lyr.erase_cell(c)
		FieldEntry.AttackHint.Body:
			attack_hint_lyr.set_cell(c, 1, Vector2i(2, 0))
		FieldEntry.AttackHint.Projectile:
			attack_hint_lyr.set_cell(c, 1, Vector2i(3, 0))
		FieldEntry.AttackHint.Spawn:
			attack_hint_lyr.set_cell(c, 1, Vector2i(4, 0))
		FieldEntry.AttackHint.Explosive:
			attack_hint_lyr.set_cell(c, 1, Vector2i(5, 0))


# tile coord operation
func global_to_offset(v: Vector2) -> Vector2i:
	return ground_lyr.local_to_map(ground_lyr.to_local(v))

func offset_to_global(v: Vector2i) -> Vector2:
	return ground_lyr.to_global(ground_lyr.map_to_local(v))

func get_tile_size() -> Vector2:
	return ground_lyr.tile_set.tile_size as Vector2 * scale

func snap(v: Vector2) -> Vector2:
	var s := global_to_offset(v)
	return offset_to_global(s)

static func offset_to_axial(v: Vector2i) -> Vector2i:
	return Vector2i(
		v.x - floori(float(v.y) / 2.0),
		v.y
	)

static func axial_to_offset(v: Vector2i) -> Vector2i:
	return Vector2i(
		v.x + floori(float(v.y) / 2.0),
		v.y
	)

static func axial_dist(v: Vector2i) -> int:
	return max(abs(v.x), abs(v.y), abs(v.x + v.y))

static func range_array(v: Vector2i, r: int) -> Array[Vector2i]:
	r -= 1
	var res: Array[Vector2i] = []
	for i in range(-r, 0):
		for j in range(-r - i, r + 1):
			res.append(Vector2i(j, i))
	for i in range(0, r+1):
		for j in range(-r, r - i + 1):
			res.append(Vector2i(j, i))

	return res.map(func(w): return v + w)
