extends Camera2D
class_name Cam

const ZOOM_MAX := 2.0
const ZOOM_MIN := 0.4
const ZOOM_FACTOR := 4
const ZOOM_AMOUNT := 1.2

var zoom_target := 1.0

var mouse_middle_before := false
var mouse_middle_pos := Vector2.ZERO

func _process(delta: float) -> void:
	zoom.x += (zoom_target - zoom.x) / ZOOM_FACTOR
	zoom.y = zoom.x
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
		if mouse_middle_before:
			position -= (get_viewport().get_mouse_position() - mouse_middle_pos) / zoom.x
		mouse_middle_before = true
		mouse_middle_pos = get_viewport().get_mouse_position()
	else:
		mouse_middle_before = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				zoom_target *= ZOOM_AMOUNT
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				zoom_target /= ZOOM_AMOUNT
			zoom_target = clamp(zoom_target, ZOOM_MIN, ZOOM_MAX)
