extends Ally


signal throw_suriken_end

@onready var PROJ = preload("uid://bck2yp8rta0f2")
@onready var game: Node2D = get_node("/root/Game")
@onready var plan: AllyAttackPlanner = get_node("/root/Game/%AllyAttackPlanner")

@onready var drag_cmp: DragCmp = $DragCmp
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var dotted_circle: DottedCircle = $DottedCircle

func _ready() -> void:
	drag_cmp.drag_start.connect(animation_tree.start_hold)
	drag_cmp.drag_end.connect(animation_tree.end_hold)

	drag_cmp.drag_start.connect(dotted_circle.advent)
	drag_cmp.drag_end.connect(dotted_circle.fade)

func _die_fx():
	animation_tree['parameters/transition/transition_request'] = "die"
	animation_tree['parameters/TimeSeek 2/seek_request'] = 0.0

	await get_tree().create_timer(0.25).timeout

func throw_suriken():
	var n: Projectile = PROJ.instantiate()
	var target := plan.query(self)
	if target and is_instance_valid(target) and not target.is_queued_for_deletion():
		game.add_child(n)
		await n.launch(global_position, target)
	throw_suriken_end.emit()
