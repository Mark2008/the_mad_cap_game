## Autoload (TurnSys)
extends Node

signal start_turn
signal end_turn

var cnt := 0

## emit from topnii
func trigger_turn():
	start_turn.emit()

	await get_tree().process_frame
	while cnt > 0:
		await get_tree().process_frame

	end_turn.emit()

func add_actor():
	cnt += 1

func end_actor():
	cnt -= 1
