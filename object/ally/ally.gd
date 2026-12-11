extends FObj
class_name Ally

func damage(_d: int):
	_die_fx()
	_kill_data()

func _kill_data():
	var e := field.get_entry(get_offset())
	e.node = null
	e.occupy = FieldEntry.Occupy.Blank
	TurnSys.end_actor(self)
	list.remove_ally(self)
	print('뒤짐')
	queue_free()

func _die_fx():
	print(self, '뒤져야함')
