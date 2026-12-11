extends Node2D
class_name TurnActionAlly

func subscribe():
	TurnSys.assign.connect(TurnSys.add_actor)
	TurnSys.start_turn.connect(_on_turn_started)

func _ready() -> void:
	## dont override this
	subscribe()
	_setup()

func _setup():
	## abstract
	## implement this
	pass

func _on_turn_started():
	## abstract
	## implement thsi
	pass
