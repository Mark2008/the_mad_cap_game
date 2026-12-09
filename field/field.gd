extends Node2D
class_name Field


@onready var ground_lyr: TileMapLayer = $GroundLyr
@onready var occupy_hint_lyr: TileMapLayer = $OccupyHintLyr


var data: Dictionary[Vector2i, FieldEntry] = {}


# tile internal data operation
func is_occupied(c: Vector2i) -> bool:
	return data.has(c)

func get_entry(c: Vector2i) -> FieldEntry:
	return data[c]

func new_entry(c: Vector2i, entry: FieldEntry) -> bool:
	if is_occupied(c):
		return false
	data[c] = entry
	return true

func pop_entry(c: Vector2i) -> bool:
	if is_occupied(c):
		data.erase(c)
		return true
	return false

func move_entry(from: Vector2i, to: Vector2i) -> bool:
	if not is_occupied(from) or is_occupied(to):
		return false

	var e := get_entry(from)
	new_entry(to, e)
	return true


# tile coord operation
func global_to_offset(v: Vector2) -> Vector2i:
	return ground_lyr.local_to_map(ground_lyr.to_local(v))

func offset_to_global(v: Vector2i) -> Vector2:
	return ground_lyr.to_global(ground_lyr.map_to_local(v))

func get_tile_size() -> Vector2i:
	return ground_lyr.tile_set.tile_size

func snap(v: Vector2) -> Vector2:
	var s := global_to_offset(v)
	return offset_to_global(s)
