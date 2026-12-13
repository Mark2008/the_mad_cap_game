extends Line2D
class_name RangeLine

@onready var field: Field = get_node("/root/Game/%Field")

const shit := [
	Vector2(-0.5, -0.25),
	Vector2(0, -0.5),
	Vector2(0.5, -0.25),
	Vector2(0.5, 0.25),
	Vector2(0, 0.5),
	Vector2(-0.5, 0.25),
	Vector2(-0.5, -0.25),
]

const shagal := [
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(-1, 1),
	Vector2i(-1, 0),
	Vector2i(0, -1),
	Vector2i(1, -1),
]

const dd := [
	Vector2i(0, -1),
	Vector2i(1, -1),
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(-1, 1),
	Vector2i(-1, 0),
]

func apply_range(off: Vector2i, r: int):
	var tween := create_tween()
	var points_start = points
	var points_end = make_range(off, r)
	if len(points_start) == len(points_end):
		tween.tween_method(
			func (v: float):
				points = range(len(points_start)).map(
					func(i: int):
						return points_start[i].lerp(points_end[i], v)
				),
			0.0,
			1.0,
			0.2,
		).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	else:
		points = points_end

func make_range(off: Vector2i, r: int) -> Array[Vector2]:
	var a := Field.offset_to_axial(off)
	var res: Array[Vector2] = []
	var size := field.get_tile_size()

	var n := r - 1
	for d in range(6):
		for i in range(n+1):
			var g := field.offset_to_global(Field.axial_to_offset(a + dd[d] * n + shagal[d] * i))
			res.append(g + shit[d] * size)
			res.append(g + shit[d+1] * size)
		res.pop_back()
	res.push_back(res[0])
	res.push_back(res[1])

	return res
