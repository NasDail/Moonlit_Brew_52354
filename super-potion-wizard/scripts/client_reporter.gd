extends Area2D

@export var client: Node2D
@export var player: CharacterBody2D
@export var ui_to_show: Control
var tried_to_report: bool = false
func _ready() -> void:
	ui_to_show.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D or tried_to_report or client.state != Global.ClientState.WAITING_ORDER:
		return;
	tried_to_report = true
	client.caught()
	if client.is_bad:
		player.state = Global.PlayerState.REPORTING
		ui_to_show.visible = true

func _on_report_button_pressed() -> void:
	ui_to_show.visible = false

func _on_dont_report_button_pressed() -> void:
	ui_to_show.visible = false
