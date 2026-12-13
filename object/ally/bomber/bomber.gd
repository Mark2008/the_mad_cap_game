extends Ally
class_name Bomber

@onready var drop = preload('uid://dlh1sdd3is02w')
@onready var spawner: ObjectSpawner = get_node("/root/Game/%ObjectSpawner")

@onready var drag_cmp: DragCmp = $DragCmp
@onready var tree: AnimationTree = $AnimationTree
@onready var dotted_circle: DottedCircle = $DottedCircle

var hold_target := 0.0

func _ready() -> void:
	drag_cmp.drag_start.connect(func(): hold_target = 1.0)
	drag_cmp.drag_end.connect(func(): hold_target = 0.0)

	drag_cmp.drag_start.connect(dotted_circle.advent)
	drag_cmp.drag_end.connect(dotted_circle.fade)

func _process(delta: float) -> void:
	tree['parameters/Blend2/blend_amount'] += (hold_target - tree['parameters/Blend2/blend_amount']) / 4

func _die_fx():
	tree['parameters/Transition/transition_request'] = 'die'

	await get_tree().create_timer(0.5).timeout

func install_bomb():
	var n := spawner.spawn(get_offset(), "bomber_drop") as BomberDrop
	n.setup(get_offset())
