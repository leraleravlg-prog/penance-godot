extends CanvasLayer

var hp_label: Label
var essence_label: Label

func _ready() -> void:
	hp_label = Label.new()
	hp_label.position = Vector2(8, 4)
	hp_label.add_theme_color_override("font_color", Color(0.86, 0.80, 0.68))
	add_child(hp_label)
	essence_label = Label.new()
	essence_label.position = Vector2(272, 4)
	essence_label.add_theme_color_override("font_color", Color(0.78, 0.58, 0.28))
	add_child(essence_label)

func refresh(hp: int, essence: int) -> void:
	hp_label.text = "ЖИЗНЬ " + str(hp)
	essence_label.text = str(essence)
