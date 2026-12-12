extends CanvasLayer
class_name HUD


@onready var game: Game = get_node("/root/Game")

@onready var wave_lbl: Label = $WaveLbl
@onready var coin_lbl: Label = $H/CoinLbl

func _ready() -> void:
	TurnSys.hud_update_wave.connect(
		func():
			wave_lbl.text = "Wave " + str(TurnSys.wave)
	)


func _process(_d):
	coin_lbl.text = str(game.coin)
