extends Node2D
class_name Topnii

const ROT := 1.0


@onready var sprocket: Node3D = $SubViewport/Node3D/topnii/Sprocket
@onready var crank: Node3D = $SubViewport/Node3D/topnii/Crank

@onready var countdown_lbl: Label = $CountdownLbl

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var meta_ply: AnimationPlayer = $MetaPly

var trans_state := 0
var last_rot_y := 0.0

var countdown := 11


func _ready() -> void:
	TurnSys.end_turn.connect(func():
		countdown = 11
		lbl_update()
	)

func _process(delta: float) -> void:
	if not TurnSys.is_running():
		crank.rotate_y(ROT * delta * 2.0 * PI)

		if last_rot_y > 0.0 and crank.rotation.y < 0.0:
			next_cycle()
		last_rot_y = crank.rotation.y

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
		TurnSys.trigger_turn()

	lbl_update()

func lbl_update():
	countdown_lbl.text = str(countdown)
