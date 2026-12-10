extends Node
class_name ObjectSpawner

@export var scenes: Dictionary[StringName, PackedScene]
@export var target: Node2D

@onready var field: Field = %Field
@onready var list: ObjList = %ObjList

var domain: Array[Vector2i] = []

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

func spawn_foe(off: Vector2i, key: StringName) -> Foe:
	var n := _spawn(off, "foe_" + key)
	list.add_foe(n)
	return n

# func calculate_domain(r: int):
	# domain = Field.range_array()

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
