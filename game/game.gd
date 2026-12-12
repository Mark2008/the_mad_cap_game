extends Node2D
class_name Game



var coin := 5


func _process(delta: float) -> void:
	if InputManager.pressed("speed_up"):
		Engine.time_scale = 5.0
	else:
		Engine.time_scale = 1.0

# 정말 atomic하군.
func spend_coin(a: int) -> bool:
	if coin >= a:
		coin -= a
		return true
	return false
