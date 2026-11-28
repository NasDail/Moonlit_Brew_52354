extends StaticBody2D

@export var ui_to_show: Control

func _ready() -> void:
	ui_to_show.visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D:
		return
	ui_to_show.visible = true
	


func _on_back_button_pressed() -> void:
	ui_to_show.visible = false
