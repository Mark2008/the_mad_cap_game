extends Node
class_name ObjectSpawnPlanner

@export var spawner: ObjectSpawner

func _ready() -> void:
	assert(spawner)

	TurnSys.end_turn.connect(plan)

	await get_tree().process_frame
	base_spawn()
	plan()

func base_spawn():
	spawner.spawn_topnii(Vector2i.ZERO)
	spawner.spawn_ally(
		Vector2i(3, 0),
		"suriken",
	)

func plan():
	plan_attack()
	plan_spawn()

func plan_attack():
	## plan existing foes
	pass

func plan_spawn():
	## plan of prescribed spawn thing idk

	## TODO: change strategy
	pass
