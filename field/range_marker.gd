extends Node2D
class_name RangeMarker

@onready var list: ObjList = %ObjList

@onready var topnii_range: RangeLine = $TopniiRange
@onready var ally_range: RangeLine = $AllyRange
@onready var ally_range_outline: RangeLine = $AllyRangeOutline

func _ready() -> void:
	TurnSys.range_update.connect(
		func():
			var off := list.get_topnii().get_offset()
			Setting.topnii_base_off = off
			set_range(off)
	)

func set_range(off: Vector2):
	topnii_range.apply_range(off, Setting.TOPNII_MOVE_RANGE)
	ally_range.apply_range(off, Setting.ALLY_MOVE_RANGE)
	ally_range_outline.apply_range(off, Setting.ALLY_MOVE_RANGE)
