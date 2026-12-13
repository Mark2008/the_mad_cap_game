## Autoload (TurnSys)
extends Node

enum Phase {
	Dead,
	User,
	Run,
	Other,
}

var phase := Phase.Dead

signal initial_setting

signal foe_plan
signal foe_spawn
signal ally_plan

signal assign
signal start_turn	# cnt up, acturally conduct the turn
signal _end_turn_internal
signal end_turn

signal topnii_start
signal topnii_end

signal foe_spawn_forreal

signal hud_update_wave
signal range_update

signal startup_main_scene
signal game_over
signal real_game_over

var actors: Dictionary[Node, bool] = {}

var wave := 0
var running := false

func _ready() -> void:
	process_priority = -99999
# 	await get_tree().process_frame
# 	game_loop()

func game_loop():
	actors.clear()
	phase = Phase.Other
	startup_main_scene.emit()
	initial_setting.emit()

	while phase != Phase.Dead:
		phase = Phase.Other
		range_update.emit()
		foe_plan.emit()
		foe_spawn.emit()
		ally_plan.emit()
		topnii_start.emit()

		phase = Phase.User
		await topnii_end
		if phase == Phase.Dead:
			break

		phase = Phase.Run
		wave += 1
		hud_update_wave.emit()

		assign.emit()
		running = true
		start_turn.emit()

		if not actors.is_empty(): # dont need condition future
			await _end_turn_internal
			if phase == Phase.Dead:
				break
		running = false
		end_turn.emit()
		phase = Phase.Other

		foe_spawn_forreal.emit()


func add_actor(n: Node):
	actors[n] = true
	_put('add actor ' + str(n))

func end_actor(n: Node):
	if actors.has(n):
		actors.erase(n)
		_put('end actor ' + str(n) + ", actors left: " + str(len(actors)))
		if actors.is_empty():
			_end_turn_internal.emit()

func is_running():
	return phase == Phase.Run

func _put(s: String):
	## for debug
	print('[TurnSys] ',s)

func get_phase() -> Phase:
	return phase

func game_over_f():
	phase = Phase.Dead
	game_over.emit()

	Setting.last = wave
	Setting.high = max(wave, Setting.high)

func game_over_real_real():
	get_tree().reload_current_scene()
