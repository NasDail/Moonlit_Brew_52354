extends StaticBody2D
@export var ui_to_show: Control

@onready var player: CharacterBody2D = %Player

func _ready() -> void:
	ui_to_show.visible = false

func _on_back_button_pressed() -> void:
	ui_to_show.visible = false
	print("back button pressed")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D or player.has_recipe_book:
		return
	ui_to_show.visible = true
	print("Shown recipe book from area2D")


func _on_recipe_book_button_pressed() -> void:
	if player.has_recipe_book:
		ui_to_show.visible = true
