extends Node2D
class_name TurnAction

func subscribe():
	TurnSys.start_turn.connect(func():
		TurnSys.add_actor()
		_on_turn_started()
	)

func _ready() -> void:
	subscribe()

func _on_turn_started():
	## abstract
	## implement thsi
	pass
