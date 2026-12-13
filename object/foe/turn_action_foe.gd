extends Node2D
class_name TurnActionFoe
## Override: `_setup`, `_on_plan`, `_on_turn_started`

@onready var parent: Foe = get_parent()
@onready var field: Field = get_node("/root/Game/%Field")
@onready var list: ObjList = get_node("/root/Game/%ObjList")

func subscribe():
	TurnSys.foe_plan.connect(
		func():
			if not is_queued_for_deletion():
				_on_plan()
	)
	TurnSys.assign.connect(add_actor)
	TurnSys.start_turn.connect(
		func():
			await _on_turn_started()
			TurnSys.end_actor(get_parent())
	)
	parent.killed.connect(_on_killed)

func add_actor():
	# should not be lambda
	TurnSys.add_actor(get_parent())

func _ready() -> void:
	## dont override this
	subscribe()
	_setup()

func _setup():
	## abstract
	## implement this
	pass

func _on_plan():
	## abstract
	## implement thsi
	pass

func _on_turn_started():
	## abstract
	## implement thsi
	pass

func _on_killed():
	remove_occupy()
	auto_attack_clear()
	queue_free()


# helpers
# axi coord is cool so

const dd := [
	Vector2i(0, -1),
	Vector2i(1, -1),
	Vector2i(-1, 0),
	Vector2i(1, 0),
	Vector2i(-1, 1),
	Vector2i(0, 1),
]

func get_axi() -> Vector2i:
	return parent.get_axial()

func get_off() -> Vector2i:
	return parent.get_offset()

func is_attack_blank(a: Vector2i) -> bool:
	var e := field.get_entry(Field.axial_to_offset(a))
	return e.attack_hint == FieldEntry.AttackHint.Blank



func random_dir() -> Vector2i:
	return dd[randi_range(0, 5)]

func random_pursue_dir(axi: Vector2i) -> Vector2i:
	var _min := INT32_MAX
	var res = []
	for d in dd:
		var dist := Field.axial_dist(get_axi() + d - axi)
		if dist < _min:
			_min = dist
			res.clear()
		if dist == _min:
			res.append(d)
	return res[randi_range(0, len(res) - 1)]

func random_pursue_dir_topnii() -> Vector2i:
	var axi := list.get_topnii().get_axial()
	return random_pursue_dir(axi)

func random_pursue_dir_ally_or_topnii() -> Vector2i:
	var axi := closest_ally_or_topnii().get_axial()
	return random_pursue_dir(axi)

func random_pursue_dir_ally() -> Vector2i:
	var ally := closest_ally()
	if not ally:
		return random_pursue_dir(list.get_topnii().get_axial())
	return random_pursue_dir(ally.get_axial())

func closest_ally() -> Ally:
	if list.get_allies().is_empty():
		return null

	var _min := INT32_MAX
	var res = []
	for ally in list.get_allies():
		var dist := Field.axial_dist(get_axi() - ally.get_axial())
		if dist < _min:
			_min = dist
			res.clear()
		if dist == _min:
			res.append(ally)
	return res[randi_range(0, len(res) - 1)]

func closest_ally_or_topnii() -> FObj:
	var topnii := list.get_topnii()
	var ally := closest_ally()
	if not ally:
		return topnii
	var d_topnii := Field.axial_dist(topnii.get_axial() - get_axi())
	var d_ally := Field.axial_dist(ally.get_axial() - get_axi())

	if d_topnii == d_ally:
		return [ally, topnii][randi_range(0, 1)]
	elif d_topnii > d_ally:
		return ally
	else:
		return topnii

#region attack

const HINT_BODY = FieldEntry.AttackHint.Body
const HINT_PROJECTILE = FieldEntry.AttackHint.Projectile
const HINT_SPAWN = FieldEntry.AttackHint.Spawn


var auto_attack_o: Array[Vector2i] = []
func auto_attack_maker(a_s: Array[Vector2i], hint: FieldEntry.AttackHint):
	auto_attack_o.clear()
	for a in a_s:
		var o := Field.axial_to_offset(a)
		var e := field.get_entry(o)
		e.attack_hint = hint
		field.update(o)

		auto_attack_o.append(o)

func auto_attack_execute():
	for i in range(len(auto_attack_o)):
		var e := field.get_entry(auto_attack_o[i])
		match e.occupy:
			FieldEntry.Occupy.Ally, FieldEntry.Occupy.Topnii:
				if e.node:
					(e.node as FObj).damage(1)
		e.attack_hint = FieldEntry.AttackHint.Blank
		field.update(auto_attack_o[i])

func auto_attack_clear():
	for o in auto_attack_o:
		var e := field.get_entry(o)
		e.attack_hint = FieldEntry.AttackHint.Blank
		field.update(o)

#endregion

func make_occupy():
	var o := get_off()
	var e := field.get_entry(o)
	e.occupy = FieldEntry.Occupy.Foe
	e.node = get_parent()
	field.update(o)

func remove_occupy():
	var o := get_off()
	var e := field.get_entry(o)
	e.occupy = FieldEntry.Occupy.Blank
	e.node = null
	field.update(o)

func tree_wait(tree: AnimationTree, anim_key: StringName):
	while true:
		var finished = await tree.animation_finished
		if finished == anim_key:
			return
