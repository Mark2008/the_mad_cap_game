extends Node
class_name FieldInfiniteScroller

@onready var cam: Cam = get_node("/root/Game/%Cam")
@onready var field: Field = get_node("..")
@onready var ground_lyr: TileMapLayer = get_node("../GroundLyr")


func _process(delta) -> void:
	## TODO

	var shift := get_viewport().get_visible_rect().size / (cam.zoom * 2.0)
	var center := cam.get_screen_center_position()
	var v1 := field.global_to_offset(center - shift) - Vector2i(5, 5)
	var v2 := field.global_to_offset(center + shift) + Vector2i(5, 5)

	# print(v1)
	# print(v2)
	fill_ground(v1, v2)

func fill_ground(v1: Vector2i, v2: Vector2i):
	var Mx := max(v1.x, v2.x) as int
	var mx := min(v1.x, v2.x) as int
	var My := max(v1.y, v2.y) as int
	var my := min(v1.y, v2.y) as int

	for i in range(my, My + 1):
		for j in range(mx, Mx + 1):
			var off := Vector2i(j, i)
			ground_lyr.set_cell(off, 0, Vector2i(gen_ground(Field.offset_to_axial(off)), 0))

func gen_ground(v: Vector2i) -> int:
	var a := v.x - v.y
	return a - floori(a / 3.0) * 3
