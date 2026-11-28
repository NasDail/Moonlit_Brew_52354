extends Control

@onready var label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	label.clear()
	label.append_text("[b][font_size=32]Day " + str(GameState.current_day) + " ended![/font_size][/b]\n\n")
	label.append_text("Current coins: " + str(GameState.player_coins) + "$\n")
	label.append_text("Current reputation: " + str(GameState.player_reputation) + "%\n")
	label.append_text("Clients served: " + str(GameState.clients_served_today) + "/" + str(GameState.CLIENTS_PER_DAY) + "\n\n")
	
	if GameState.player_reputation < 20:
		label.append_text("[color=red]Be careful! The demon is close...[/color]")

func _on_next_day_button_pressed() -> void:
	GameState.next_day()
