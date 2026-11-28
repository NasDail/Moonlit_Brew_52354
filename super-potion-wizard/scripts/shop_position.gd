extends Panel

@export var player: CharacterBody2D
@export var upgrade_id: String = ""
var upgrade_name: String = ""
var price: int = 0
var max_buy_count: int = 1
var type: String = ""
var value: float = 0.0

@onready var text_label: Label = $TextLabel
@onready var buy_button: Button = $BuyButton
@onready var price_label: Label = $PriceLabel
@onready var buy_count_label: Label = $BuyCountLabel

var buy_count: int = 0

func _ready() -> void:
	var upgrade_data = get_upgrade_data()
	
	if upgrade_data:
		upgrade_name = upgrade_data["name"]
		price = upgrade_data["price"]
		max_buy_count = upgrade_data["max_level"]
		type = upgrade_data["type"]
		value = upgrade_data["value"]
	
	buy_count = GameState.upgrades_bought.get(upgrade_id, 0)
	
	price_label.text = "Price: " + str(price) + "$"
	text_label.text = upgrade_name
	
	buy_count_label.text = "Bought: " + str(buy_count) + "/" + str(max_buy_count)

func get_upgrade_data() -> Dictionary:
	for u in DataLoader.upgrades_data:
		if u.get("id") == upgrade_id:
			return u
	return {}

func _on_buy_button_pressed() -> void:
	if player.coins < price:
		print("Not enough money for upgrade!")
		return
	if buy_count >= max_buy_count:
		print("Can't buy more of this!")
		return
	
	player.coins -= price
	buy_count += 1
	
	var current_lvl = GameState.upgrades_bought.get(upgrade_id, 0)
	GameState.upgrades_bought[upgrade_id] = current_lvl + 1
	
	apply_effect()
	
	buy_count_label.text = "Bought: " + str(buy_count) + "/" + str(max_buy_count)

func apply_effect() -> void:
	match type:
		"ADD_SPEED":
			player.speed += value
		"ADD_TIME":
			Global.time_per_order += value
		"COINS_MULTIPLIER":
			player.coins_mult += value
		"RECIPE_BOOK":
			player.has_recipe_book = true
		_:
			print("Unknown upgrade type: ", type)
