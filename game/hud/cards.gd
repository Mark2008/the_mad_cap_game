extends Control
class_name Cards


const CARD_DRAW_CNT := 3

@export var datas: Dictionary[StringName, CardData]

@onready var card = preload("uid://bsilbew7p72pk")
@onready var target: Control = $H



func _ready() -> void:
	var keys := datas.keys()
	keys.sort()
	for key in keys:
		var n := card.instantiate() as Card
		var data := datas[key]
		n.setup.call_deferred(data.texture, data.price)
		target.add_child(n)
