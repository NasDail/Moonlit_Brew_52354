extends Node

var potions_data: Array = []
var upgrades_data: Array = []

func _ready() -> void:
	load_potions()
	load_upgrades()

func load_potions() -> void:
	var file = FileAccess.open("res://data/potions.json", FileAccess.READ)
	if file:
		var json = JSON.parse_string(file.get_as_text())
		if json and json.has("potions"):
			potions_data = json["potions"]
			print("Загружено зелий: ", potions_data.size())
		else:
			print("Ошибка парсинга JSON зелий!")

func load_upgrades() -> void:
	var file = FileAccess.open("res://data/upgrades.json", FileAccess.READ)
	if file:
		var json = JSON.parse_string(file.get_as_text())
		if json and json.has("upgrades"):
			upgrades_data = json["upgrades"]
		else:
			print("Ошибка парсинга upgrades.json!")
