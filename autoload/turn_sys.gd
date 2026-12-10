## Autoload (TurnSys)
extends Node

signal pre_turn		# ie. spawn enemies
signal start_turn	# acturally conduct the turn
signal end_turn

signal update_wave

var wave := 0
var cnt := 0
var running := false

## emit from topnii
func trigger_turn():
	wave += 1
	update_wave.emit()

	pre_turn.emit()
	start_turn.emit()

	if cnt == 0:
		push_error("no actor")
	else:
		running = true

func is_running():
	return running

func add_actor():
	cnt += 1

func end_actor():
	cnt -= 1
	if cnt <= 0:
		end_turn.emit()
		running = false
