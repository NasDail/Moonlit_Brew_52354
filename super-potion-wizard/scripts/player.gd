extends CharacterBody2D

@export var speed: float = 400.0

@onready var sprite: AnimatedSprite2D = $Sprite2D
@onready var potion_station: StaticBody2D = %PotionStation

var reputation: int:
	get: return GameState.player_reputation
	set(val): GameState.player_reputation = clamp(val, 0, 100)

var coins: int:
	get: return GameState.player_coins
	set(val): GameState.player_coins = val

var coins_mult: float:
	get: return GameState.player_coins_mult
	set(val): GameState.player_coins_mult = val

var has_portable_book: bool:
	get: return GameState.has_portable_book
	set(val): GameState.has_portable_book = val

var target: Vector2
var left_hand: ItemData
var right_hand: ItemData

var state: Global.PlayerState
var can_move: bool

var normal_left_hand_texture := load("res://assets/art/ui/left_hand.png")
var normal_right_hand_texture := load("res://assets/art/ui/right_hand.png")
var blocked_right_hand_texture := load("res://assets/art/ui/lock.png")

var is_hand_blocked: bool = false
var has_recipe_book: bool = false

func _ready() -> void:
	free_left_hand()
	free_right_hand()
	state = Global.PlayerState.IDLE
	target = global_position
	
	for upgrade_id in GameState.upgrades_bought:
		var level = GameState.upgrades_bought[upgrade_id]
		match upgrade_id:
			"speed_boost": speed += 20 * level
			"patience_boost": Global.time_per_order += 5.0 * level
			"money_boost": coins_mult += 0.15 * level
			"recipe_book": has_portable_book = true

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("lmb_click"):
		target = get_global_mouse_position()
		state = Global.PlayerState.WALK
		if sprite.scale.x > 0 and target.x < global_position.x:
			sprite.scale.x *= -1
		if sprite.scale.x < 0 and target.x > global_position.x:
			sprite.scale.x *= -1

func _physics_process(delta: float) -> void:
	if state == Global.PlayerState.REPORTING:
		potion_station.ui_to_show.visible = false
		state = Global.PlayerState.REPORTING
	if potion_station.ui_to_show.visible:
		state = Global.PlayerState.COOK
	match state:
		Global.PlayerState.IDLE:
			sprite.play("default")
			can_move = false
		Global.PlayerState.COOK:
			sprite.play("default")
		Global.PlayerState.REPORTING:
			sprite.play("default")
		Global.PlayerState.WALK:
			sprite.play("walk")
	
	if state != Global.PlayerState.COOK and state != Global.PlayerState.REPORTING:
		if global_position.distance_to(target) < 5.0:
			state = Global.PlayerState.IDLE
			return
		var direction = (target - global_position).normalized()
		var collision = move_and_collide(direction * speed * delta)
		if collision:
			target = global_position
			state = Global.PlayerState.IDLE

func equip_left(item: ItemData):
	left_hand = item
func equip_right(item: ItemData):
	if not is_hand_blocked:
		right_hand = item

func equip_free(item: ItemData) -> bool:
	if is_hand_free(left_hand):
		equip_left(item)
		return true
	if is_hand_free(right_hand):
		equip_right(item)
		return true;
	return false


func _on_left_hand_button_pressed() -> void:
	if state != Global.PlayerState.COOK or is_hand_free(left_hand):
		free_left_hand()
		return
	potion_station.ingredients.append(left_hand)
	%Flask.add_ingredient_color(left_hand)
	free_left_hand()

func _on_right_hand_button_pressed() -> void:
	if is_hand_blocked:
		return
	if state != Global.PlayerState.COOK or is_hand_free(right_hand):
		free_right_hand()
		return
	potion_station.ingredients.append(right_hand)
	%Flask.add_ingredient_color(right_hand)
	free_right_hand()

func _on_storage_button_pressed(path: NodePath) -> void:
	var btn := get_node(path) as Button
	equip_free(btn.ingredient)

func block_hand() -> void:
	is_hand_blocked = true
	free_right_hand()
	right_hand.icon = blocked_right_hand_texture
func unblock_hand() -> void:
	if not is_hand_blocked:
		return
	is_hand_blocked = false
	free_right_hand()
	right_hand.icon = normal_right_hand_texture

func free_right_hand() -> void:
	right_hand = ItemData.new()
	right_hand.icon = normal_right_hand_texture
	right_hand.name = "none"
func free_left_hand() -> void:
	left_hand = ItemData.new()
	left_hand.icon = normal_left_hand_texture
	left_hand.name = "none"
func is_hand_free(hand: ItemData) -> bool:
	return hand.name == "none"

func add_reputation(amount: int) -> int:
	reputation += amount
	reputation = clamp(reputation, 0, 100)
	return reputation
