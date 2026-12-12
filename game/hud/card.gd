extends TextureRect
class_name Card


@onready var price_lbl: Label = $PriceLbl

var mouse_in := false

func setup(tex: Texture, _price: int):
	texture = tex
	price_lbl.text = str(_price)

func _ready() -> void:
	mouse_entered.connect(func(): mouse_in = true)
	mouse_exited.connect(func(): mouse_in = false)

# func _process(delta: float) -> void:
