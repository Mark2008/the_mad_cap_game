extends Node2D
class_name HpBar


@export var foe: Foe

@onready var camera: Cam = get_node("/root/Game/%Cam")
@onready var main: ProgressBar = $Main
@onready var sub: ProgressBar = $Main/Sub


func _ready() -> void:
	assert(foe)

	TurnSys.end_turn.connect(nesang)


func _process(_delta: float) -> void:
	main.value = (float(foe.hp.v) / foe.hp.m) * 100.0
	sub.value = max(sub.value, main.value)

	scale = Vector2(0.4, 0.4) / camera.zoom

func nesang():
	var tween := create_tween()
	tween.tween_property(
		sub,
		"value",
		main.value,
		0.3
	)
