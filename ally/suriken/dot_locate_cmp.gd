extends Node
class_name DotLocateCmp

var last_pos := Vector2.ZERO

func update(dotted_circle: DottedCircle):
	dotted_circle.global_position = (get_parent() as Node2D).global_position
