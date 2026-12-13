extends Node
class_name ObjectSpawnPlanner

@export var recipe: Array[PlanShagal]
@export var spawner: ObjectSpawner
@onready var field: Field = %Field

func _ready() -> void:
	assert(spawner)

	assert(recipe)
	for r in recipe:
		for aaa in r.p:
			assert(("foe_" + aaa) in spawner.scenes.keys())

	TurnSys.initial_setting.connect(base_spawn)
	TurnSys.foe_spawn.connect(plan_spawn)

func base_spawn():
	spawner.spawn_topnii(Vector2i.ZERO)
	spawner.spawn_ally(
		Vector2i(3, 0),
		"suriken",
	)
	spawner.spawn_foe_immediate(
		Vector2i(-3, -3),
		"alfa",
	)

func plan_spawn():
	## plan of prescribed spawn thing idk

	## TODO: change strategy

	var to_spawn: Array[StringName] = []
	if len(recipe) <= TurnSys.wave:
		to_spawn = [
			"alfa",
			"bravo",
			"charlie",
		] * floor(float(TurnSys.wave) / 30)
	else:
		to_spawn = recipe[TurnSys.wave].p


	if to_spawn.is_empty():
		return

	var topnii_off := spawner.list.get_topnii().get_offset()
	var topnii_axi := Field.offset_to_axial(topnii_off)
	var domain = Field.range_array(topnii_off, Setting.FOE_SPAWN_RANGE_MAX).filter(
		func(x): return Field.axial_dist(topnii_axi - Field.offset_to_axial(x)) >= Setting.FOE_SPAWN_RANGE_MIN
	)

	## TODO: time complexity
	for a in range(len(domain)):
		var i = randi_range(0, len(domain) - 1)

		if available_spawn(domain[i]):
			var key := to_spawn.back() as StringName
			to_spawn.pop_back()
			spawner.spawn_foe_placeholder(domain[i], key)

		if to_spawn.is_empty():
			break

		domain.pop_at(i) # andweeeeee O(n)

func available_spawn(v: Vector2i) -> bool:
	var e := field.get_entry(v)
	return e.occupy == FieldEntry.Occupy.Blank and e.attack_hint == FieldEntry.AttackHint.Blank
