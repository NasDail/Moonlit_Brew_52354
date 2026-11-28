extends Control

@onready var player: CharacterBody2D = %Player
@onready var coins_label: Label = $HBoxContainer/CoinsLabel
@onready var reputation_label: Label = $HBoxContainer/ReputationLabel
@onready var client: Area2D = $"../../Client"
@onready var deadline_label: Label = $HBoxContainer/DeadlineLabel

func _process(delta: float) -> void:
	coins_label.text = "Coins: " + str(player.coins) + "$"
	reputation_label.text = "Reputation: " + str(player.reputation) + "%"
	deadline_label.text = "Deadline: " + str(snappedf(client.order_deadline.time_left, 0.1))
