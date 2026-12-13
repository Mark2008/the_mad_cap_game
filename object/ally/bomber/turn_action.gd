extends TurnActionAlly

@onready var tree: AnimationTree = get_node("../AnimationTree")

func _on_turn_started():
	tree['parameters/Transition/transition_request'] = 'attack'

	await tree_wait(tree, 'attack')
	tree['parameters/Transition/transition_request'] = 'idle'
