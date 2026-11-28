extends Button
@onready var player: CharacterBody2D = %Player

func _process(delta: float) -> void:
	if player.has_recipe_book:
		visible = true
	else:
		visible = false
