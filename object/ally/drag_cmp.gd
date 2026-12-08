extends Area2D
class_name DragCmp


signal drag_start
signal drag_end


@onready var field: Field = get_tree().current_scene.get_node('%Field')

@export var target_follow: TargetFollow

var dragging := false
var shift := Vector2.ZERO

var mouse_in := false

func _ready() -> void:
	assert(target_follow)

	# 병리적;;
	mouse_entered.connect(func(): mouse_in = true)
	mouse_exited.connect(func(): mouse_in = false)

func _process(delta: float) -> void:
	if dragging:
		var v := get_global_mouse_position() + shift
		var snap := field.snap(v)
		target_follow.global_position = snap

	if Input.is_action_just_pressed("MLB") and mouse_in:
		drag_start.emit()
		dragging = true
		shift = (get_parent() as Node2D).global_position - get_global_mouse_position()

	if Input.is_action_just_released("MLB"):
		drag_end.emit()
		dragging = false

func get_target_pos() -> Vector2:
	return get_global_mouse_position() + shift
