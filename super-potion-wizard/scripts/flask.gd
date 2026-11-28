extends Node2D

var color: Color
@onready var water: Sprite2D = $Water

func add_ingredient_color(ingredient: ItemData) -> void:
	water.modulate.r = (modulate.r + ingredient.color.r) / 2.0
	water.modulate.b = (modulate.b + ingredient.color.b) / 2.0
	water.modulate.g = (modulate.g + ingredient.color.g) / 2.0

func clear_color() -> void:
	water.modulate = Color.WHITE
