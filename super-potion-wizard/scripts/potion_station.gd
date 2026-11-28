extends StaticBody2D

@export var ui_to_show: Control

@onready var cooking_time_selector: SpinBox = $"../Cooking/CookingUI/Background/CookingTimeSelector"

var ingredients: Array[ItemData] = []
var ready_potions: Array[PotionData] = []

func _ready() -> void:
	ui_to_show.visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D:
		return
	ui_to_show.visible = true

func _on_back_button_pressed() -> void:
	cooking_time_selector.value = 0
	ui_to_show.visible = false

func _on_clear_ingredients_button_pressed() -> void:
	ingredients.clear()
	%Flask.clear_color()

func _on_clear_potions_button_pressed() -> void:
	ready_potions.clear()
	print(match_potion(ready_potions))

func _on_ready_button_pressed() -> void:
	var potion := PotionData.new()
	potion.ingredients = ingredients.duplicate(true)
	potion.cooking_time = int(cooking_time_selector.value)
	ready_potions.append(potion)
	ingredients.clear()
	%Flask.clear_color()
	print("ready: ", ready_potions)
	for ing in potion.ingredients:
		print(ing.name)
	print(match_potion(ready_potions))

func match_potion(matching: Array[PotionData]) -> Array[int]:
	var res: Array[int] = []
	var json_potions = DataLoader.potions_data
	
	for to_match in matching:
		var found := -1
		
		for i in json_potions.size():
			var json_potion = json_potions[i]
			var json_ingredients = json_potion["ingredients"]
			
			if int(json_potion["cooking_time"]) != to_match.cooking_time:
				continue
				
			if json_ingredients.size() != to_match.ingredients.size():
				continue
				
			var flag := true
			for j in json_ingredients.size():
				if json_ingredients[j] != to_match.ingredients[j].name:
					flag = false
					break
			
			if flag:
				found = i
				break
				
		res.append(found)
	return res
