extends Node
class_name DotLocateCmp

var target_pos := Vector2.ZERO

@onready var field: Field = get_tree().current_scene.get_node('%Field')

func update(dotted_circle: DottedCircle):
	var pos := (get_parent() as Node2D).global_position
	target_pos = field.snap(pos)
	dotted_circle.global_position += (target_pos - dotted_circle.global_position) / 4
