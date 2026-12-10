extends Node
class_name ObjectSpawner

@export var scenes: Dictionary[StringName, PackedScene]
@export var target: Node2D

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
