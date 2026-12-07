extends Node
class_name DotLocateCmp

var last_pos := Vector2.ZERO

func update(fallcheck: FallCheckCmp, dotted_circle: DottedCircle):
	## TODO temporarily off
	# if fallcheck.is_on_floor():
	# 	last_pos = fallcheck.global_position
	dotted_circle.global_position = last_pos
