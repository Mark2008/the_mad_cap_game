@abstract
extends Node2D
class_name FObj


## TODO make loose coupling
func get_offset() -> Vector2i:
	return (get_node("/root/Game/%Field") as Field).global_to_offset(global_position)

func get_axial() -> Vector2i:
	return Field.offset_to_axial(get_offset())

@abstract func damage(d: int)
