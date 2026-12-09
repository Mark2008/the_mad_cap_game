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

	last_axi_s = dd.map(func(d): return Field.offset_to_axial(off) + d)
	for axi in last_axi_s:
		var e := FieldEntry.new()
		e.node = get_parent() as Node2D
		field.new_entry(Field.axial_to_offset(axi), e)


func check_occupied(off) -> bool:
	## override

	var aaa := Field.offset_to_axial(off)
	for d in dd:
		if Field.axial_dist(aaa + d - last_axi_s[3]) >= 2 and field.is_occupied(Field.axial_to_offset(aaa + d)):
			return true
	return false

func move_entry(off: Vector2i):
	## override
	## 정시ㅣㄴ병MAXX코드I롸잇ㅋ
	var arr := dd.map(func(d):
		var o := Field.axial_to_offset(last_axi_s[3] + d)
		var e := field.get_entry(o)
		field.pop_entry(o)
		return e
	)
	var aaa := Field.offset_to_axial(off)
	range(7).map(func(i):
		last_axi_s[i] = aaa + dd[i]
		field.new_entry(Field.axial_to_offset(aaa + dd[i]), arr[i])
	)
