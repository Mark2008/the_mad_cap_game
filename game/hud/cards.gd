extends Control
class_name Cards


const CARD_DRAW_CNT := 3

@export var datas: Dictionary[StringName, CardData]

@onready var card = preload("uid://bsilbew7p72pk")
@onready var game: Game = get_node("/root/Game")
@onready var spawner: ObjectSpawner = get_node("/root/Game/%ObjectSpawner")
@onready var target: Control = $H



func _ready() -> void:
	# var keys := datas.keys()
	var keys := ["suriken", "bomber"] # 그 죄송한데 공사중
	keys.sort()
	for key in keys:
		var n := card.instantiate() as Card
		var data := datas[key]
		n.setup.call_deferred(data.texture, data.price)
		target.add_child(n)

		n.purchase.connect(func(): purchase(key))

func purchase(key: StringName):
	var data := datas[key]
	if game.spend_coin(data.price):
		spawner.spawn_ally_aljalttak(key)
	else:
		print('그 죄송한데 돈이 없어요')
