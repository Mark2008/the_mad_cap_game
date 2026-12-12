extends Node
class_name AllyAttackPlanner


@onready var list: ObjList = %ObjList

var atks: Dictionary[Ally, Foe] = {}

func _ready() -> void:
	TurnSys.ally_plan.connect(plan)

func plan():
	atks.clear()
	print('나는 계획하다!!')

	for ally in list.get_allies():
		plan_each(ally)


func plan_each(ally: Ally):
	var foes := foes_order_closest(ally.get_axial())
	var target := foes[0] # 정렬을왜한거야 ㅋ
	atks[ally] = target


func foes_order_closest(a: Vector2i) -> Array[Foe]:
	var foes := list.get_foes()
	foes.sort_custom(func(x, y): return Field.axial_dist(a - x.get_axial()) < Field.axial_dist(a - y.get_axial()))
	return foes

func query(ally: Ally) -> Foe:
	return atks[ally]
