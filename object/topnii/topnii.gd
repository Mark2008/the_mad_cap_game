extends Node3D
class_name TopNii

@onready var sprocket: MeshInstance3D = $Sprocket
@onready var handle: Node3D = $Handle

const ROT := 4.0

func _process(delta: float) -> void:
	handle.rotate_y(ROT * delta)
