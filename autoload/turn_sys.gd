## Autoload (TurnSys)
extends Node

signal start_turn

## emit from topnii
func next_turn():
	start_turn.emit()
	pass
