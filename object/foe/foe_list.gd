extends Node
class_name ObjList

var topnii: Topnii = null
var allies: Array[Ally] = []
var foes: Array[Foe] = []


# topnii

func assign_topnii(n: Topnii):
	topnii = n

func get_topnii() -> Topnii:
	return topnii

# allies
func add_ally(a: Ally):
	allies.append(a)

func remove_allie(a: Ally):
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
