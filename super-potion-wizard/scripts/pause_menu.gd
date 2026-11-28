extends Control
@onready var pause_menu: CanvasLayer = $".."

func _ready() -> void:
	visible = false
	pause_menu.visible = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()

func toggle_pause() -> void:
	var new_pause_state = not get_tree().paused
	get_tree().paused = new_pause_state
	visible = new_pause_state

func _on_continue_button_pressed() -> void:
	get_tree().paused = false
	visible = false

func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
