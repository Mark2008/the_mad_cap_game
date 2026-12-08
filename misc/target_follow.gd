extends Marker2D
class_name TargetFollow

var factor := 4.0

func _ready() -> void:
	top_level = true
	global_position = (get_parent() as Node2D).global_position

func _process(delta: float) -> void:
	var p := get_parent() as Node2D
	p.global_position += (global_position - p.global_position) / factor
