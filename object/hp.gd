extends Resource
class_name Hp

signal depleted

@export var m: int = 5
@export var v: int = 5

var deplete_emit := false

# 아니 set이 왜 안되
func fix(a: int):
	v = clamp(a, 0, m)

func damage(a: int):
	v = clamp(v - a, 0, m)
	if v == 0 and not deplete_emit:
		depleted.emit()
		deplete_emit = true
