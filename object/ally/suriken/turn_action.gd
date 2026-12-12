extends TurnActionAlly

@onready var tree: AnimationTree = get_node("../AnimationTree")

func _on_turn_started():
	tree["parameters/transition/transition_request"] = "attack"
	tree["parameters/TimeSeek/seek_request"] = 0.0

	await get_parent().throw_suriken_end

	tree["parameters/transition/transition_request"] = "idle"
