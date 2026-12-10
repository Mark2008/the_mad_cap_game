extends Node
class_name ObjectSpawner

@export var scenes: Dictionary[StringName, PackedScene]
@export var target: Node2D

@onready var field: Field = %Field

func _ready() -> void:
	assert(target)

func spawn(off: Vector2i, key: StringName) -> bool:
	if not scenes.has(key):
		push_error("nonexist key")
		return false

	var n := scenes[key].instantiate() as Node2D
	n.global_position = field.offset_to_global(off)
	target.add_child(n)

	return true
