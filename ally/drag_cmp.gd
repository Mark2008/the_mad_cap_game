extends Area2D
class_name DragCmp


@export var fall_check: FallCheckCmp

var dragging := false
var shift := Vector2.ZERO

var last_on_floor_pos := Vector2.ZERO

func _ready() -> void:
	assert(fall_check)
	input_event.connect(_on_input_event)
	
func _process(delta: float) -> void:
	if dragging:
		get_parent().global_position = get_global_mouse_position() + shift

	
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			dragging = event.pressed
			shift = get_parent().global_position - get_global_mouse_position()
