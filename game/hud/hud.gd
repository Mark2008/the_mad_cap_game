extends CanvasLayer
class_name HUD


@onready var game: Game = get_node("/root/Game")

@onready var wave_lbl: Label = $WaveLbl
@onready var coin_lbl: Label = $H/CoinLbl


func _process(_d):
	wave_lbl.text = "Wave " + str(TurnSys.wave)
	coin_lbl.text = str(game.coin)
