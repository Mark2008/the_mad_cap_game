extends Node2D
class_name Projectile


@export var dmg: int = 1

func launch(from: Vector2, to_node: FObj):
	await _on_launch(from, to_node)
	if to_node:
		to_node.damage(dmg)
	_kill_data()
	_kill_fx()
	queue_free()

@warning_ignore_start("unused_parameter")
func _on_launch(from: Vector2, to_node: FObj):
	## override
	pass

func _kill_data():
	pass

func _kill_fx():
	pass
