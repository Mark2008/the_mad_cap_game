extends Foe
class_name FoeCharlie

@onready var sprite: Node2D = $N
@onready var tree: AnimationTree = $AnimationTree
@onready var action: TurnActionFoe = $TurnActionFoe

func _damage_fx():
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
	tree_wait(tree, 'die')
