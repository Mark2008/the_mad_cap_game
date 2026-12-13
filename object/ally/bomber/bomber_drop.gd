extends Node2D
class_name BomberDrop

@export var damage := 5

@onready var field: Field = get_node("/root/Game/%Field")
@onready var list: ObjList = get_node("/root/Game/%ObjList")

var offs = []

func setup(off: Vector2i):
	var a := Field.offset_to_axial(off)

	for d in Field.dd_ex:
		var o := Field.axial_to_offset(a + d)
		var e := field.get_entry(o)
		e.attack_hint = FieldEntry.AttackHint.Explosive
		field.update(o)
		offs.append(o)

	TurnSys.start_turn.connect(
		func():
			kill()
			queue_free()
	)

func kill():
	for o in offs:
		for n in list.get_fobj_shagal(o):
			n.damage(damage)
		var e := field.get_entry(o)
		e.attack_hint = FieldEntry.AttackHint.Blank
		field.update(o)
