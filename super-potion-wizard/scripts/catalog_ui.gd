extends Control

func _ready() -> void:
	visible = false


func _on_shop_button_pressed() -> void:
	visible = not visible
