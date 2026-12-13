extends Foe
class_name FoeAlfa

@onready var sprite: Sprite2D = $Sprite2D
@onready var tree: AnimationTree = $AnimationTree


func _damage_fx():
	# sprite.material.set('shader_parameter/a', 1.0)
	sprite.material['shader_parameter/a'] = 1.0

	var tween := create_tween()
	tween.tween_property(
		sprite.material,
		"shader_parameter/a",
		0.0,
		0.2,
	)

func _die_fx():
	tree['parameters/Transition/transition_request'] = 'die'

	await get_tree().create_timer(1.0).timeout
