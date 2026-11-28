extends Control

@onready var recipe_text: RichTextLabel = $ScrollContainer/RecipeText

func _ready() -> void:
	generate_recipe_text()
	visible = false

func generate_recipe_text() -> void:
	recipe_text.clear()
	recipe_text.append_text("[b][font_size=24]RECIPE BOOK[/font_size][/b]\n\n")
	
	var potions = DataLoader.potions_data
	
	if potions.is_empty():
		recipe_text.append_text("[color=red]Recipes aren't loaded...[/color]")
		return
		
	for potion in potions:
		var potion_name = potion["name"]
		var time = int(potion["cooking_time"])
		var ingredients = potion["ingredients"]
		
		recipe_text.append_text("[b][color=yellow]" + potion_name + "[/color][/b]\n")
		recipe_text.append_text("  Cooking time: " + str(time) + " magical time units.\n")
		
		var ing_text = ""
		for ing in ingredients:
			ing_text += ing + ", "
		
		if ing_text.length() > 0:
			ing_text = ing_text.substr(0, ing_text.length() - 2)
		else:
			ing_text = "Not needed"
			
		recipe_text.append_text("  Ingredients: [color=yellow]" + ing_text + "[/color]\n\n")
		
	recipe_text.append_text("\n")
