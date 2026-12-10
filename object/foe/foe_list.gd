extends Node
class_name FoeList


var foes: Array[Foe] = []

func add_foe(f: Foe):
	foes.append(f)

func remove_foe(f: Foe):
	foes.erase(f)

func get_foes() -> Array[Foe]:
	return foes
