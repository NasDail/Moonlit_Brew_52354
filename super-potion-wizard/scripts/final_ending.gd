extends Control

@onready var label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	var avg = Global.final_average_reputation
	label.clear()
	
	if avg < 50:
		label.append_text("[color=red][b]BAD ENDING: Hell[/b][/color]\n\n")
		label.append_text("Your reputation was so poor that a local demon took you away to the underworld to brew potions for all eternity...")
	elif avg < 65:
		label.append_text("[color=orange][b]NORMAL ENDING: Average potion maker[/b][/color]\n\n")
		label.append_text("You survived. Your shop didn’t go bust, but it didn’t become legendary, either. You brew potions for the local peasants.")
	elif avg < 90:
		label.append_text("[color=blue][b]GOOD ENDING: World-famous[/b][/color]\n\n")
		label.append_text("Your honesty is the stuff of legend. A line of clients stretches all the way to the horizon, and kings come asking you to brew them a potion.")
	else:
		label.append_text("[color=gold][b]BEST ENDING: Great Mage[/b][/color]\n\n")
		label.append_text("You have reached the pinnacle of mastery. Not only have you brewed thousands of potions, but you have also maintained an impeccable reputation. You have been chosen to lead the Alchemists' Guild!")
