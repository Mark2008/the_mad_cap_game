extends Sprite2D
class_name DottedCircle

var alpha_target := 0.0

func advent():
	alpha_target = 1.0

func fade():
	alpha_target = 0.0

func _ready():
	modulate.a = 0.0

func _process(_d):
	modulate.a += (alpha_target - modulate.a) / 4
