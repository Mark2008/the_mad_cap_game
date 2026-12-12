extends FObj
class_name Foe


signal killed

@export var hp: Hp

func _ready() -> void:
	print('적은 생성되다!!')
	## DO NOT OVERRIDE
	hp.depleted.connect(
		func():
			print('뒤짐')
			killed.emit()
			_kill_data()
			await _die_fx()
			queue_free()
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

func _die_fx():
	## override
	pass

func _damage_fx():
	pass


func damage(d: int):
	hp.damage(d)
	_damage_fx()
