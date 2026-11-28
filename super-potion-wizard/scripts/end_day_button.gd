extends Control


func _process(delta: float) -> void:
	if GameState.is_day_over and not visible:
		await get_tree().create_timer(4.0).timeout
		visible = true

func _on_pressed() -> void:
	GameState.end_day()
