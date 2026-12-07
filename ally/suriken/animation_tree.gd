extends AnimationTree

var hold_target := 0.0

func start_hold():
	hold_target = 1.0
	print('start hold')

func end_hold():
	hold_target = 0.0

func _process(delta: float) -> void:
	self['parameters/Blend2/blend_amount'] += (hold_target - self['parameters/Blend2/blend_amount']) / 4
