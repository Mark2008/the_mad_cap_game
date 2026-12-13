extends FObj
class_name Foe


signal killed

@export var hp: Hp
@export var coin_drop: int = 2

@onready var game: Game = get_node("/root/Game")

func _ready() -> void:
	## DO NOT OVERRIDE
	hp.depleted.connect(
		func():
			killed.emit()
			_kill_data()
			game.earn_coin(coin_drop)
			await _die_fx()
			queue_free()
	)
	_setup()

func _setup():
	## override
	pass

func _kill_data():
	var e := field.get_entry(get_offset())
	e.node = null
	e.occupy = FieldEntry.Occupy.Blank
	TurnSys.end_actor(self)
	list.remove_foe(self)

func _die_fx():
	## override
	pass

func _damage_fx():
	pass


func damage(d: int):
	hp.damage(d)
	_damage_fx()

func tree_wait(tree: AnimationTree, anim_key: StringName):
	while true:
		var finished = await tree.animation_finished
		if finished == anim_key:
			return
