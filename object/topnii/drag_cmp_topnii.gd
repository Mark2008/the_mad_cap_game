extends DragCmp

const dd := [
	Vector2i(0, -1),
	Vector2i(1, -1),
	Vector2i(-1, 0),
	Vector2i(0, 0),
	Vector2i(1, 0),
	Vector2i(-1, 1),
	Vector2i(0, 1),
]

var last_axi_s: Array = []

func ready_field():
	## override
	var off := field.global_to_offset(_gg())
	_gg_s(field.offset_to_global(off))

	var a0 := Field.offset_to_axial(off)

	last_axi_s = dd.map(func(d):
		var a := a0 + d as Vector2i
		var o := Field.axial_to_offset(a)
		var e := field.get_entry(o)
		e.node = get_parent() as Node2D
		e.occupy = FieldEntry.Occupy.Topnii
		field.update(o)

		return a
	)

func check_occupied(off) -> bool:
	if Field.axial_dist(Field.offset_to_axial(off) - Field.offset_to_axial(Setting.topnii_base_off)) >= Setting.TOPNII_MOVE_RANGE - 1:
		return true

	var aaa := Field.offset_to_axial(off)
	for d in dd:
		if Field.axial_dist(aaa + d - last_axi_s[3]) >= 2 and field.is_occupied(Field.axial_to_offset(aaa + d)):
			return true
	return false

func move_entry(off: Vector2i):
	## override
	for a in last_axi_s:
		var o := Field.axial_to_offset(a)
		var e := field.get_entry(o)
		e.node = null
		e.occupy = FieldEntry.Occupy.Blank
		field.update(o)

	var aaa := Field.offset_to_axial(off)
	last_axi_s = dd.map(func(d):
		var o := Field.axial_to_offset(aaa + d)
		var e := field.get_entry(o)
		e.node = get_parent() as Node2D
		e.occupy = FieldEntry.Occupy.Topnii
		field.update(o)
		return aaa + d
	)
