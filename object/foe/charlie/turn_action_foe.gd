extends TurnActionFoe

var dir := Vector2i.ZERO

@onready var tree: AnimationTree = get_node("../AnimationTree")


var atk_off := Vector2i.ZERO
var atk_type := 0

func _setup():
	make_occupy()

	# parent.killed.connect(
	# 	func():
	# 		print('뒤졋고', self)
	# 		queue_free()
	# )

func _on_plan():
	var target: FObj = closest_ally()
	if not target:
		target = list.get_topnii()

	if false:
	# if randf() < 0.7:
		atk_type = 0

		auto_attack_maker([target.get_axial()], HINT_PROJECTILE)

	else:
		atk_type = 1

		auto_attack_maker([target.get_axial()], HINT_BODY)

	atk_off = Field.axial_to_offset(target.get_axial())


func _on_turn_started():
	auto_attack_execute()

	print(atk_type)
	if atk_type == 0:
		tree['parameters/Transition/transition_request'] = "attack"
		await tree_wait(tree, 'attack')

		for n in list.get_ally_shagal(atk_off):
			n.damage(1)

	elif atk_type == 1:
		remove_occupy()

		tree['parameters/Transition/transition_request'] = "die"
		await tree_wait(tree, 'die')

		parent.global_position = field.offset_to_global(atk_off)

		for n in list.get_ally_shagal(atk_off):
			n.damage(1)

		tree['parameters/Transition/transition_request'] = "tp"
		await tree_wait(tree, 'imnotdiee')

		make_occupy()

	tree['parameters/Transition/transition_request'] = "idle"
