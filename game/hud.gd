extends CanvasLayer
class_name HUD


@onready var wave_lbl: Label = $WaveLbl

func _ready() -> void:
	TurnSys.hud_update_wave.connect(
		func():
			wave_lbl.text = "Wave " + str(TurnSys.wave)
	)
