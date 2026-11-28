extends Area2D

@onready var order_deadline: Timer = $OrderDeadline
@onready var timer_between_orders: Timer = $TimerBetweenOrders
@onready var potion_station: StaticBody2D = %PotionStation
@onready var player: CharacterBody2D = %Player
@onready var label: Label = $DialogueUI/Label
@onready var bad_dialogue_timer: Timer = $BadDialogueTimer
@onready var money_dialogue_timer: Timer = $MoneyDialogueTimer
@onready var sprites: AnimatedSprite2D = $Sprite2D

@export var client_reporter: Area2D

var gender: bool
var sprite_idx: int

var orders: Array[int]

var state: Global.ClientState = Global.ClientState.BEFORE_ORDER
var start_pos: Vector2
var enter_offset := 650.0
var move_duration := 2.0

var time_per_order := 50

var is_bad: bool
var shown_bad_dialogue: bool = false
var shown_money_dialogue: bool = false
func leave(dialogue: String):
	order_deadline.stop()
	timer_between_orders.stop()
	bad_dialogue_timer.stop()
	label.text = dialogue
	orders.clear()
	potion_station.ready_potions.clear()
	client_reporter.ui_to_show.visible = false
	if not GameState.is_day_over:
		timer_between_orders.start(randi_range(5, 10))
	sprites.play("walk" + str(sprite_idx))
	sprites.scale.x = 1
	move_to_target(start_pos, move_duration)
	shown_bad_dialogue = false
	shown_money_dialogue = false
	client_reporter.tried_to_report = false
	
	if state == Global.ClientState.GOT_ORDER or state == Global.ClientState.WAITING_ORDER:
		GameState.add_client_served()

func _ready() -> void:
	start_pos = global_position
	timer_between_orders.start(randi_range(2, 6))
	shown_bad_dialogue = false

func _on_bad_dialogue_timer_timeout() -> void:
	if shown_money_dialogue:
		return
	if shown_bad_dialogue:
		label.text = ""
	else:
		label.text = "( I hope that's all for my evil ritual >:) )"
		shown_bad_dialogue = true
		bad_dialogue_timer.start(randf_range(2.0, 5.0))

func _on_timer_between_orders_timeout() -> void:
	if GameState.is_day_over:
		return
	sprite_idx = randi_range(1, sprites.sprite_frames.get_animation_names().size() / 2)
	label.text = ""
	sprites.scale.x = -1
	sprites.play("walk" + str(sprite_idx))
	await move_to_target(Vector2(start_pos.x - enter_offset, start_pos.y), move_duration)
	state = Global.ClientState.BEFORE_ORDER
	is_bad = (randi_range(1, 3) == 1)
	sprites.play("idle" + str(sprite_idx))

func _on_order_deadline_timeout() -> void:
	state = Global.ClientState.GOT_ORDER
	var player_potions: Array = potion_station.match_potion(potion_station.ready_potions)
	player_potions.sort()
	orders.sort()
	print("DEADLINE!\nYour potions: ", player_potions)
	print("My potions: ", orders)
	if player_potions == orders:
		if is_bad:
			player.coins += 50
			leave("Thank you >:)")
		else:
			player.coins += 50 * player.coins_mult
			player.add_reputation(5)
			leave("Thanks :)")
	else:
		if is_bad:
			leave("Man, I had such\na wicked plan in my mind >:(")
		else:
			leave("I won't come here again :(")
			player.add_reputation(-10)


func _on_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D:
		return
	if state == Global.ClientState.BEFORE_ORDER:
		make_order()
	elif state == Global.ClientState.WAITING_ORDER:
		order_deadline.stop()
		order_deadline.timeout.emit()

func _on_body_exited(body: Node2D) -> void:
	if body is not CharacterBody2D or state != Global.ClientState.WAITING_ORDER:
		return
	if is_bad:
		bad_dialogue_timer.start(5.0)
	label.text = ""


func make_order():
	var order_size := 1 
	orders.resize(order_size)
	label.text = ""
	var all_potions = DataLoader.potions_data
	orders[0] = randi_range(0, all_potions.size() - 1)
	
	var hints_array = all_potions[orders[0]]["hints"]
	var random_hint = hints_array.pick_random()
	
	label.text = random_hint + "\n"
	
	print("Client ordered potion under index: ", orders[0])
	state = Global.ClientState.WAITING_ORDER
	
	var time = randi_range(Global.time_per_order, Global.time_per_order + 5)
	order_deadline.start(time)

func move_to_target(target: Vector2, duration: float) -> void:
	var tween = create_tween()
	tween.tween_property(self, "position", target, duration)
	await tween.finished


func caught() -> void:
	if not is_bad:
		leave("How dare you?!")
	else:
		shown_money_dialogue = true
		label.text = "Wait, wait, let’s work this out...\nI'll give you 150 coins,\nand you just make some potions\nfor me - and as far as anyone knows,\nnothing was ever said >:)"


func _on_report_button_pressed() -> void:
	player.add_reputation(10)
	leave("I knew I'd get caught...")
	


func _on_dont_report_button_pressed() -> void:
	label.text = "Here are your coins >:)"
	player.coins += 150
	money_dialogue_timer.start(2.5)
	player.add_reputation(-15)


func _on_money_dialogue_timer_timeout() -> void:
	label.text = ""

func get_time_left() -> float:
	return order_deadline.time_left
