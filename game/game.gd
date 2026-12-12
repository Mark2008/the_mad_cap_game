extends Node2D
class_name Game



var coin := 5


func _process(delta: float) -> void:
	if Input.is_action_pressed("speed_up"):
		Engine.time_scale = 5.0
	else:
		Engine.time_scale = 1.0
