extends Node2D
class_name TurnActionFoe
## Override: `_setup`, `_on_plan`, `_on_turn_started`

@onready var parent: Foe = get_parent()
@onready var field: Field = get_node("/root/Game/%Field")

func subscribe():
	TurnSys.foe_plan.connect(_on_plan)
	TurnSys.start_turn.connect(func():
		TurnSys.add_actor()
		_on_turn_started()
	)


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


# helpers
# axi coord is cool so

func get_axi() -> Vector2i:
	return Field.offset_to_axial(parent.get_offset())

func is_attack_blank(a: Vector2i) -> bool:
	var e := field.get_entry(Field.axial_to_offset(a))
	return e.attack_hint == FieldEntry.AttackHint.Blank



func random_dir() -> Vector2i:
	#아니썅왜0~5임
	match randi_range(0,5):
		0: return Vector2i(0, -1)
		1: return Vector2i(1, -1)
		2: return Vector2i(-1, 0)
		3: return Vector2i(1, 0)
		4: return Vector2i(-1, 1)
		5: return Vector2i(0, 1)
		_:
			@warning_ignore("unreachable_pattern")
			assert(false, 'unreachable')
			return Vector2i.ZERO



#region attack

const HINT_BODY = FieldEntry.AttackHint.Body
const HINT_PROJECTILE = FieldEntry.AttackHint.Projectile
const HINT_SPAWN = FieldEntry.AttackHint.Spawn


var auto_attack_o: Array[Vector2i] = []
func auto_attack_maker(a_s: Array[Vector2i], hint: FieldEntry.AttackHint):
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
				(e.node as FObj).damage(1)
		e.attack_hint = FieldEntry.AttackHint.Blank
		field.update(auto_attack_o[i])

#endregion
