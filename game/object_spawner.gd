extends Node
class_name ObjectSpawner

const ALJALTTAK_START := 5

@export var scenes: Dictionary[StringName, PackedScene]
@export var target: Node2D

@onready var planner: AllyAttackPlanner = %AllyAttackPlanner
@onready var field: Field = %Field
@onready var list: ObjList = %ObjList


func _ready() -> void:
	assert(target)

func spawn_topnii(off: Vector2i) -> Topnii:
	var n := _spawn(off, "topnii")
	list.assign_topnii(n)
	return n

func spawn_ally(off: Vector2i, key: StringName) -> Ally:
	var n := _spawn(off, "ally_" + key)
	list.add_ally(n)
	return n

func spawn_ally_aljalttak(key: StringName) -> Ally:
	var r := ALJALTTAK_START
	while true:
		var candid = Field.range_array(list.get_topnii().get_axial(), r)
		for i in range(len(candid)):
			var ii := randi_range(0, len(candid) - 1)
			var o := Field.axial_to_offset(candid[ii])
			if field.is_occupied(o):
				candid.pop_at(ii)
				continue

			var ally := spawn_ally(o, key)
			planner.plan_each(ally)
			return ally

		r += 2 # 아주 비효율적이에요
		if r > 70:
			# 미쳤구나
			assert(false, ";;;")
	return null

func spawn_foe_immediate(off: Vector2i, key: StringName) -> Foe:
	## only use at initial setting
	var n := _spawn(off, "foe_" + key)
	list.add_foe(n)
	return n

func spawn_foe_placeholder(off: Vector2i, key: StringName) -> FoePlaceholder:
	var n := FoePlaceholder.new()
	n.spawner = self
	n.field = field
	n.off = off
	n.key = key
	target.add_child(n)
	return n

func spawn_foe_real(np: FoePlaceholder):
	var n := _spawn(np.off, "foe_" + np.key)
	list.add_foe(n)

##외부접근금지금지금지금짐ㄱㅁㄴㅇㄹ
func _spawn(off: Vector2i, key: StringName) -> Node2D:
	## 외부에서쓰지마쓰지마쓰지마쓰지마쓰지마
	if not scenes.has(key):
		push_error("nonexist key")
		return null

	var n := scenes[key].instantiate() as Node2D
	n.global_position = field.offset_to_global(off)
	target.add_child(n)

	return n
