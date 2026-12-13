extends Control

@onready var player: AnimationPlayer = $AnimationPlayer

@onready var last_lbl: Label = $V/Last
@onready var high_lbl: Label = $V/High

func _ready() -> void:
	process_priority = -100
	summon()

	TurnSys.real_game_over.connect(
		func():
			summon()
	)

func summon():
	player.play("start")

func game_start():
	player.play("clear")
	TurnSys.game_loop()

func _process(_delta: float) -> void:

	if Setting.high == 0:
		last_lbl.visible = false
		high_lbl.visible = false
	elif Setting.high == Setting.last:
		last_lbl.visible = false
		high_lbl.visible = true
	else:
		last_lbl.visible = true
		high_lbl.visible = true

	last_lbl.text = "LAST: Wave " + str(Setting.last)
	high_lbl.text = "HIGH: Wave " + str(Setting.high)

	if TurnSys.phase == TurnSys.Phase.Dead:
		if InputManager.just_pressed("MLB"):
			InputManager.lock("MLB")
			game_start()

		InputManager.lock("MMB")
		InputManager.lock("MRB")
