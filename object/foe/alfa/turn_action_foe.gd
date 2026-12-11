extends TurnActionFoe

var dir := Vector2i.ZERO

func _on_plan():
	var a := get_axi()
	dir = random_pursue_dir_ally_or_topnii()

	auto_attack_maker(
		[
			a + dir,
			a + dir * 2,
		], HINT_BODY
	)

func _on_turn_started():
	auto_attack_execute()

	var tween := create_tween()
	tween.tween_property(
		parent,
		"global_position",
		field.offset_to_global(Field.axial_to_offset(get_axi() + dir * 2)),
		0.3
	).set_trans(Tween.TRANS_QUAD)

	await tween.finished
	TurnSys.end_actor()
