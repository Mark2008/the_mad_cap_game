extends Node2D
class_name FoePlaceholder

## generate foe


# DI
var field: Field
var spawner: ObjectSpawner
var off: Vector2i
var key: StringName

func _ready() -> void:
	assert(spawner)
	assert(field)

	TurnSys.pre_turn.connect(
		func():
			var e := field.get_entry(off)
			e.attack_hint = FieldEntry.AttackHint.Blank
			spawner.spawn_foe_real(self)
	)

	# apply hint
	var e := field.get_entry(off)
	e.attack_hint = FieldEntry.AttackHint.Spawn
	field.update(off)
