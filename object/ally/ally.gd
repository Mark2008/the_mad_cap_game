extends FObj
class_name Ally

func damage(_d: int):
	_kill_data()
	await _die_fx()
	queue_free()

func _kill_data():
	var e := field.get_entry(get_offset())
	e.node = null
	e.occupy = FieldEntry.Occupy.Blank
	TurnSys.end_actor(self)
	list.remove_ally(self)

func _die_fx():
	## override
	pass
