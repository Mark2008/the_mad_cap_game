extends Node2D
class_name TurnActionAlly

@onready var planner: AllyAttackPlanner = get_node("/root/Game/AttackPlanner")

func subscribe():
	TurnSys.assign.connect(add_actor)
	TurnSys.start_turn.connect(
		func():
			await _on_turn_started()
			TurnSys.end_actor(get_parent())
	)

func add_actor():
	# should not be lambda
	TurnSys.add_actor(get_parent())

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

# helper
func get_target() -> Foe:
	return planner.query(get_parent())

func tree_wait(tree: AnimationTree, anim_key: StringName):
	while true:
		var finished = await tree.animation_finished
		if finished == anim_key:
			return
