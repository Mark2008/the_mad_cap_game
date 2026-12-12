## Autoload (TurnSys)
extends Node

##
## This should be main loop for the game
##
## << Turn >>
##
## 	(game start)
##	1. initial_setting
##
## 		2. wave_plan
##
## 		4. pre_turn (generate foes)
## 		5. start_turn
## 			(perform turn)
## 		6. end_turn
## 			(topnii countdown start) -> (goto (2))
##

signal initial_setting

signal foe_plan
signal foe_spawn
signal ally_plan

signal pre_turn		# ie. spawn enemies
signal assign
signal start_turn	# cnt up, acturally conduct the turn
signal _end_turn_internal
signal end_turn

signal topnii_start
signal topnii_end

signal hud_update_wave

var actors: Dictionary[Node, bool] = {}

var wave := 0
var running := false

func _ready() -> void:
	await get_tree().process_frame
	game_loop()

func game_loop():
	initial_setting.emit()

	while true:
		foe_plan.emit()
		foe_spawn.emit()
		ally_plan.emit()
		topnii_start.emit()

		_put('waiting topnii_end')
		await topnii_end

		wave += 1
		hud_update_wave.emit()
		pre_turn.emit()

		assign.emit()
		running = true
		start_turn.emit()

		_put('waiting _end_turn_internal')
		if not actors.is_empty(): # dont need condition future
			await _end_turn_internal
		running = false
		end_turn.emit()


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
	return running

func _put(s: String):
	## for debug
	print('[TurnSys] ',s)
