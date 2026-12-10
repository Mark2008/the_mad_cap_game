extends Node
class_name ObjectSpawnPlanner

@export var spawner: ObjectSpawner

func _ready() -> void:
	assert(spawner)

	await get_tree().process_frame
	base_spawn()

func base_spawn():
	spawner.spawn(
		Vector2i(0, 0),
		"topnii",
	)
	spawner.spawn(
		Vector2i(3, 0),
		"ally_suriken",
	)
