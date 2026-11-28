extends Button

@export var ingredient: ItemData

func _ready() -> void:
	icon = ingredient.icon
