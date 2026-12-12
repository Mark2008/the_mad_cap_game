extends FObj
class_name Foe


signal killed

@export var hp: Hp = Hp.new(5)

func _ready() -> void:
	## DO NOT OVERRIDE
	hp.depleted.connect(
		func():
			killed.emit()
			_kill_data()
			_die_fx()
	)
	_setup()

func _setup():
	## override
	pass

func _kill_data():
	var e := field.get_entry(get_offset())
	e.node = null
	e.occupy = FieldEntry.Occupy.Blank
	TurnSys.end_actor(self)
	list.remove_foe(self)
	queue_free()

func _die_fx():
	## override
	pass

func _damage_fx():
	pass


func damage(d: int):
	hp.damage(d)
	_damage_fx()
