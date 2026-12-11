extends Projectile


func launch(from: Vector2, to_node: Node2D):
	var tween := create_tween()
	tween.tween_method(
		func (t: float): global_position = from.lerp(to_node.global_position, t),
		0.0,
		1.0,
		0.1
	)

	await tween.finished

	queue_free()
