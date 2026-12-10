extends Node2D
class_name TurnActionFoe

func subscribe():
	TurnSys.foe_plan.connect(_on_plan)
	TurnSys.start_turn.connect(func():
		TurnSys.add_actor()
		_on_turn_started()
	)


func _ready() -> void:
	## dont override this
	subscribe()
	_setup()

func _setup():
	## abstract
	## implement this
	pass

func _on_plan():
	## abstract
	## implement thsi
	pass

func _on_turn_started():
	## abstract
	## implement thsi
	pass
