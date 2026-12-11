extends TurnActionFoe

var dir := Vector2i.ZERO

@onready var tree: AnimationTree = get_node("../AnimationTree")

func _on_plan():
	var a := get_axi()
	dir = random_pursue_dir_ally_or_topnii()

	auto_attack_maker(
		[
			a + dir,
			a + dir * 2,
		], HINT_BODY
	)
	print('A', a)
	print('g', parent.global_position)

func _on_turn_started():
	auto_attack_execute()
	print('B', get_axi())
	print('g', parent.global_position)

	var tween := create_tween()
	tree['parameters/TimeSeek/seek_request'] = 0.0
	tree['parameters/Transition/transition_request'] = "attack"
	print(tree['parameters/Transition/transition_request'])

	tween.tween_property(
		parent,
		"global_position",
		field.offset_to_global(Field.axial_to_offset(get_axi() + dir * 2)),
		0.3
	).set_trans(Tween.TRANS_QUAD)


	print('roll start')
	await tween.finished
	tree['parameters/Transition/transition_request'] = "idle"
	print('roll end')
