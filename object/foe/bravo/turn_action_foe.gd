extends TurnActionFoe

var dir := Vector2i.ZERO

@onready var tree: AnimationTree = get_node("../AnimationTree")

var plan_num := 0

func _setup():
	make_occupy()

func _on_plan():
	var a := get_axi()
	var pos: Array[Vector2i] = []

	if randf() < 0.7:
		plan_num = 0
		dir = random_pursue_dir_ally_or_topnii()

		for i in range(10):
			pos.append(Vector2i(a + dir * i))
		auto_attack_maker(pos, HINT_BODY)
	else:
		plan_num = 1

		for d in Field.dd:
			pos.append(Vector2i(a + d))
		auto_attack_maker(pos, HINT_BODY)

func _on_turn_started():
	remove_occupy()
	auto_attack_execute()

	var tween := create_tween()

	if plan_num == 0:
		tree['parameters/Transition/transition_request'] = "attack"

		tween.tween_property(
			parent,
			"global_position",
			field.offset_to_global(Field.axial_to_offset(get_axi() + dir * 9)),
			1.0
		)

		await tween.finished
	else:
		tree['parameters/Transition/transition_request'] = "attack2"
		await tree_wait(tree, "attack2")

	make_occupy()
	tree['parameters/Transition/transition_request'] = "idle"

func execute_attack2():
	print('실행')
	for d in Field.dd:
		for al in list.get_ally_shagal(parent.get_offset()):
			al.damage(1)
