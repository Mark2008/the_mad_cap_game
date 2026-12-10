extends Area2D
class_name DragCmp


signal drag_start
signal drag_end


@onready var field: Field = get_tree().current_scene.get_node('%Field')

@export var target_follow: TargetFollow

var dragging := false
var shift := Vector2.ZERO

var mouse_in := false

var last_off := Vector2i.ZERO

func _ready() -> void:
	assert(target_follow)

	ready_field()

	TurnSys.start_turn.connect(end_drag)

	# 병리적;;
	mouse_entered.connect(func(): mouse_in = true)
	mouse_exited.connect(func(): mouse_in = false)

func ready_field():
	## override this
	last_off = field.global_to_offset(_gg())
	_gg_s(field.offset_to_global(last_off))

	var e := field.get_entry(last_off)
	e.node = get_parent() as Node2D
	e.occupy = FieldEntry.Occupy.Ally
	field.update(last_off)

func _process(delta: float) -> void:
	if dragging:
		var v := get_global_mouse_position() + shift
		var off := field.global_to_offset(v)
		if not check_occupied(off):
			target_follow.global_position = field.offset_to_global(off)
			move_entry(off)
			last_off = off

	# if Input.is_action_just_pressed("MLB") and mouse_in:
	# 	drag_start_f()

	if Input.is_action_just_released("MLB"):
		end_drag()

func end_drag():
	drag_end.emit()
	dragging = false

func drag_start_f():
	dragging = true
	drag_start.emit()
	shift = _gg() - get_global_mouse_position()

func check_occupied(off: Vector2i) -> bool:
	## override this
	return field.is_occupied(off)

func move_entry(off: Vector2i):
	## override this
	var e0 := field.get_entry(last_off)
	var e1 := field.get_entry(off)

	e1.node = e0.node
	e1.occupy = e0.occupy

	e0.node = null
	e0.occupy = FieldEntry.Occupy.Blank

	field.update(last_off)
	field.update(off)


func get_target_pos() -> Vector2:
	return get_global_mouse_position() + shift

func _gg() -> Vector2:
	return (get_parent() as Node2D).global_position

func _gg_s(v: Vector2):
	(get_parent() as Node2D).global_position = v
