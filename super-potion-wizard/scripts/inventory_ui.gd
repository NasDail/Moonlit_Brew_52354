extends Control

@onready var player: CharacterBody2D = %Player
@onready var left_hand_button: Button = $GridContainer/LeftHandButton
@onready var right_hand_button: Button = $GridContainer/RightHandButton

var left_empty_icon = preload("res://assets/art/ui/left_hand.png")
var right_empty_icon = preload("res://assets/art/ui/right_hand.png")

func _process(delta: float) -> void:
	if player.left_hand:
		left_hand_button.icon = player.left_hand.icon
	else:
		left_hand_button.icon = left_empty_icon
	
	if player.right_hand:
		right_hand_button.icon = player.right_hand.icon
	else:
		right_hand_button.icon = right_empty_icon
