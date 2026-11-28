extends Node

const MAX_DAYS: int = 7
const CLIENTS_PER_DAY: int = 10

var current_day: int = 1
var clients_served_today: int = 0
var daily_reputations: Array[int] = []

var player_coins: int = 100
var player_reputation: int = 50
var player_coins_mult: float = 1.0
var player_speed: float = 400.0
var has_portable_book: bool = false
var upgrades_bought: Dictionary = {}



var is_day_over: bool = false

func add_client_served() -> void:
	clients_served_today += 1
	if clients_served_today >= CLIENTS_PER_DAY:
		is_day_over = true

func end_day() -> void:
	daily_reputations.append(player_reputation)
	
	if current_day >= MAX_DAYS:
		trigger_final_ending()
	else:
		get_tree().change_scene_to_file("res://scenes/day_end.tscn")

func next_day() -> void:
	current_day += 1
	clients_served_today = 0
	is_day_over = false
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func trigger_final_ending() -> void:
	var sum = 0
	for rep in daily_reputations:
		sum += rep
	var avg = sum / float(daily_reputations.size())
	
	print("Game end! Your average reputation: ", avg)
	Global.final_average_reputation = avg
	get_tree().change_scene_to_file("res://scenes/final_ending.tscn")
