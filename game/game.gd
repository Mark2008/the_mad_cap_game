extends Node2D
class_name Game



var coin := 10


func _ready() -> void:
	TurnSys.wave = 0
	# TurnSys.startup_main_scene.connect(
	# 	func():
	# 		# process_mode = Node.PROCESS_MODE_INHERIT
	# 		Engine.time_scale = 1.0
	# )
	TurnSys.game_over.connect(
		func():
			Engine.time_scale = 0.3
			# process_mode = Node.PROCESS_MODE_DISABLED
	)
	TurnSys.real_game_over.connect(
		func():
			Engine.time_scale = 1.0
	)

func _process(delta: float) -> void:
	if TurnSys.phase == TurnSys.Phase.Dead:
		return

	if InputManager.pressed("speed_up"):
		Engine.time_scale = 5.0
	else:
		Engine.time_scale = 1.0

# 정말 atomic하군.
func spend_coin(a: int) -> bool:
	if coin >= a:
		coin -= a
		return true
	return false

func earn_coin(a: int):
	coin += a
