extends Node
class_name ObjList

var topnii: Topnii = null
var allies: Array[Ally] = []
var foes: Array[Foe] = []


func _ready() -> void:
	TurnSys.real_game_over.connect(
		func():
			for n in allies:
				n.queue_free()
			for n in foes:
				n.queue_free()
			topnii.queue_free()

			allies.clear()
			foes.clear()
	)

# topnii

func assign_topnii(n: Topnii):
	topnii = n

func get_topnii() -> Topnii:
	return topnii

# allies
func add_ally(a: Ally):
	allies.append(a)

func remove_ally(a: Ally):
	allies.erase(a)

func get_allies() -> Array[Ally]:
	return allies


# foe
func add_foe(f: Foe):
	foes.append(f)

func remove_foe(f: Foe):
	foes.erase(f)

func get_foes() -> Array[Foe]:
	return foes

# shagal! nanzzzot
# O(1)을 O(n)으로

func get_fobj_shagal(o: Vector2i) -> Array[FObj]:
	var res: Array[FObj] = []
	for f in foes:
		if f.get_offset() == o:
			res.append(f)
	for al in allies:
		if al.get_offset() == o:
			res.append(al)
	if topnii.get_offset() == o:
		res.append(topnii)
	return res

func get_ally_shagal(o: Vector2i) -> Array[Ally]:
	var res: Array[Ally] = []
	for al in allies:
		if al.get_offset() == o:
			res.append(al)
	return res
