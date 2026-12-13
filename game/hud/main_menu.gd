extends Control

@onready var player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	process_priority = -100
	summon()

func summon():
	player.play("start")

func game_start():
	player.play("clear")
	TurnSys.game_loop()

func _process(delta: float) -> void:
	if TurnSys.phase == TurnSys.Phase.Dead:
		if InputManager.just_pressed("MLB"):
			InputManager.lock("MLB")
			game_start()

	InputManager.lock("MMB")
	InputManager.lock("MRB")
