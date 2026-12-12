extends Resource
class_name Hp

signal depleted

var m: int
var v: int

func _init(_v: int) -> void:
	m = _v
	v = _v

# 아니 set이 왜 안되
func fix(a: int):
	v = clamp(a, 0, m)

func damage(a: int):
	v = clamp(v - a, 0, m)
	if v == 0:
		depleted.emit()
