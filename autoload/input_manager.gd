## Autoload (InputManager)
extends Node

var inputs: Dictionary[StringName, bool] = {}

func _ready() -> void:
	process_priority = -99999

func _process(_delta) -> void:
	reset()

func reset():
	inputs.clear()

func just_pressed(inp: StringName) -> bool:
	if not Input.is_action_just_pressed(inp):
		return false

	if not inputs.has(inp):
		return true

	return false

func pressed(inp: StringName) -> bool:
	if not Input.is_action_pressed(inp):
		return false

	if not inputs.has(inp):
		return true

	return false

func just_released(inp: StringName) -> bool:
	return Input.is_action_just_released(inp)

func lock(inp: StringName):
	inputs[inp] = true
