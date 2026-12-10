## Autoload (TurnSys)
extends Node

signal start_turn
signal end_turn

var cnt := 0
var running := false

## emit from topnii
func trigger_turn():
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
