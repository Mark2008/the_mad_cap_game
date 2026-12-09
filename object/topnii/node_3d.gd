extends Node3D

@onready var TRANSPARENT: ShaderMaterial = preload("uid://bbc43ropr4uan")

@onready var contour: Node3D = $topnii_contour



func _ready() -> void:
	for c in contour.get_children():
		var n := c as MeshInstance3D
		n.material_override = TRANSPARENT
