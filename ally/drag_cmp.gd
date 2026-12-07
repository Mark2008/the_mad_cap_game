extends Area2D
class_name DragCmp


signal drag_start
signal drag_end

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
			if not dragging and event.pressed:
				drag_start.emit()
				print('시그널보내 시그널보내 찌릿!!찌릿!!ㅊㅊ저리다..')

			if dragging and not event.pressed:
				drag_end.emit()

			dragging = event.pressed
			shift = get_parent().global_position - get_global_mouse_position()
