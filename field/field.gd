extends Node2D
class_name Field


@onready var camera: Cam = %Cam
@onready var ground: TileMapLayer = $Ground



func global_to_offset(v: Vector2) -> Vector2i:
	return ground.local_to_map(ground.to_local(v))

func offset_to_global(v: Vector2i) -> Vector2:
	return ground.to_global(ground.map_to_local(v))

func get_tile_size() -> Vector2i:
	return ground.tile_set.tile_size

func snap(v: Vector2) -> Vector2:
	var s := global_to_offset(v)
	return offset_to_global(s)

# func _process(delta: float) -> void:
# 	# test
# 	var mouse := ground.get_global_mouse_position()
# 	print(gridsnap_offset(mouse))
