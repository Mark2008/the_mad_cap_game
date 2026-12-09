extends Node2D
class_name Field


@onready var ground_lyr: TileMapLayer = $GroundLyr
@onready var occupy_hint_lyr: TileMapLayer = $OccupyHintLyr


var data: Dictionary[Vector2i, FieldEntry] = {}

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("MLB"):
		var off := global_to_offset(get_global_mouse_position())
		var e := get_entry(off)
		if e:
			for c in e.node.get_children():
				if is_instance_of(c, DragCmp):
					(c as DragCmp).drag_start_f()

func _ready() -> void:
	_fill_ground(Vector2i(-10, -10), Vector2i(10, 10))

# tile internal data operation
func is_occupied(c: Vector2i) -> bool:
	return data.has(c)

func get_entry(c: Vector2i) -> FieldEntry:
	if not data.has(c):
		return null
	return data[c]

func new_entry(c: Vector2i, entry: FieldEntry) -> bool:
	if is_occupied(c):
		return false
	data[c] = entry
	occupy_hint_lyr.set_cell(c, 1, Vector2i(0, 0))

	return true

func pop_entry(c: Vector2i) -> bool:
	if is_occupied(c):
		occupy_hint_lyr.erase_cell(c)
		data.erase(c)
		return true
	return false

func move_entry(from: Vector2i, to: Vector2i) -> bool:
	if not is_occupied(from) or is_occupied(to):
		return false

	var e := get_entry(from)
	new_entry(to, e)
	pop_entry(from)
	return true


# tile coord operation
func global_to_offset(v: Vector2) -> Vector2i:
	return ground_lyr.local_to_map(ground_lyr.to_local(v))

func offset_to_global(v: Vector2i) -> Vector2:
	return ground_lyr.to_global(ground_lyr.map_to_local(v))

func get_tile_size() -> Vector2i:
	return ground_lyr.tile_set.tile_size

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

# internal
func _fill_ground(v1: Vector2i, v2: Vector2i):
	var Mx := max(v1.x, v2.x) as int
	var mx := min(v1.x, v2.x) as int
	var My := max(v1.y, v2.y) as int
	var my := min(v1.y, v2.y) as int

	for i in range(my, My + 1):
		for j in range(mx, Mx + 1):
			var off := Vector2i(j, i)
			ground_lyr.set_cell(off, 0, Vector2i(_gen_ground(offset_to_axial(off)), 0))
			print(_gen_ground(offset_to_axial(off)))
# SRP is gone
func _gen_ground(v: Vector2i) -> int:
	var a := v.x - v.y
	return a - floori(a / 3.0) * 3
