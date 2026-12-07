extends Ally


@onready var drag_cmp: DragCmp = $DragCmp
@onready var animation_tree: AnimationTree = $AnimationTree

func _ready() -> void:
	drag_cmp.drag_start.connect(animation_tree.start_hold)
	drag_cmp.drag_end.connect(animation_tree.end_hold)
