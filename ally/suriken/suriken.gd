extends Ally


@onready var drag_cmp: DragCmp = $DragCmp
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var dotted_circle: DottedCircle = $DottedCircle
@onready var dot_locate: DotLocateCmp = $DotLocateCmp
@onready var fall_check: FallCheckCmp = $FallCheckCmp

func _ready() -> void:
	drag_cmp.drag_start.connect(animation_tree.start_hold)
	drag_cmp.drag_end.connect(animation_tree.end_hold)

	drag_cmp.drag_start.connect(dotted_circle.advent)
	drag_cmp.drag_end.connect(dotted_circle.fade)

func _process(_delta: float):
	dot_locate.update(fall_check, dotted_circle)
