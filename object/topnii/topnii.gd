extends FObj
class_name Topnii

const ROT := 1.0

signal _countdown_end_internal

@onready var sprocket: Node3D = $SubViewport/Node3D/topnii/Sprocket
@onready var crank: Node3D = $SubViewport/Node3D/topnii/Crank

@onready var countdown_lbl: Label = $CountdownLbl

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var meta_ply: AnimationPlayer = $MetaPly

@onready var view: Sprite2D = $View

var trans_state := 0
var last_rot_y := 0.0

var countdown := 11
var run := false

func _ready() -> void:
	TurnSys.topnii_start.connect(
		func():
			run = true
			countdown = 11
			lbl_update()

			await _countdown_end_internal
			run = false
			TurnSys.topnii_end.emit()
	)

func _process(delta: float) -> void:
	if run:
		crank.rotate_y(ROT * delta * 2.0 * PI)

		if last_rot_y > 0.0 and crank.rotation.y < 0.0:
			next_cycle()
		last_rot_y = crank.rotation.y


func damage(_d: int):
	TurnSys.game_over_f()

	var tween := create_tween()
	tween.tween_property(
		view.material,
		"shader_parameter/a",
		1.0,
		0.6,
	)
	await tween.finished
	TurnSys.game_over_real_real()
	Engine.time_scale = 1.0

func next_cycle():
	var tween := create_tween()
	tween.tween_property(
		sprocket,
		"rotation:y",
		sprocket.rotation.y - PI / 3.0,
		0.5
	).set_trans(Tween.TRANS_SPRING)

	meta_ply.play("jump")

	trans_state = (trans_state + 1) % 2
	animation_tree['parameters/Transition/transition_request'] = trans_state

	countdown -= 1
	if countdown == 0:
		# countdown end
		_countdown_end_internal.emit()

	lbl_update()

func lbl_update():
	countdown_lbl.text = str(countdown)
