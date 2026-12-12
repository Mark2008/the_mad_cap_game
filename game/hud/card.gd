extends TextureRect
class_name Card


signal purchase

@onready var price_lbl: Label = $PriceLbl

var mouse_in := false

func setup(tex: Texture, _price: int):
	texture = tex
	price_lbl.text = str(_price)

func _ready() -> void:
	mouse_entered.connect(func(): mouse_in = true)
	mouse_exited.connect(func(): mouse_in = false)

func _process(_delta: float) -> void:
	if mouse_in:
		if InputManager.just_pressed("MLB"):
			purchase.emit()
