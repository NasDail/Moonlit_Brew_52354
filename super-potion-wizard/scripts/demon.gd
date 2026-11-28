extends Node2D

@export var player: CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var debuff_timer: Timer = $DebuffTimer
@onready var timer_between_debuffs: Timer = $TimerBetweenDebuffs

@onready var world_env: WorldEnvironment = $"../WorldEnvironment"

var normal_player_speed: float

func _ready() -> void:
	sprite.modulate.a = 0
	timer_between_debuffs.start()
	visible = true
	normal_player_speed = player.speed

func reset_debuffs() -> void:
	world_env.environment = Environment.new()
	world_env.environment.background_mode = Environment.BG_CANVAS
	world_env.environment.glow_enabled = true
	player.speed = normal_player_speed
	player.unblock_hand()

func appear() -> void:
	print("Demon appeared!")
	await fade_alpha(1.0, 2.0)

func disappear() -> void:
	print("Demon disappeared!")
	await fade_alpha(0.0, 3.0)

func make_debuff(type: Global.Debuff) -> void:
	print("Demon makes a debuff!")
	debuff_timer.start((100 - player.reputation) / 1.5)
	world_env.environment.adjustment_enabled = true
	match type:
		Global.Debuff.BLACK_AND_WHITE:
			world_env.environment.adjustment_saturation = 0.0
		Global.Debuff.BLUR:
			world_env.environment.glow_normalized = true
			world_env.environment.glow_bloom = 1.0
			world_env.environment.glow_intensity = 1.7
		Global.Debuff.LOSE_MONEY:
			player.coins -= 100 - player.reputation
			if player.coins < 0:
				player.coins = 0
		Global.Debuff.ONE_HAND:
			player.block_hand()
		
func fade_alpha(a: float, duration: float = 1.0) -> void:
	var tween := create_tween()
	tween.tween_property(sprite, "modulate:a", a, duration)
	await tween.finished

func _on_timer_between_debuffs_timeout() -> void:
	timer_between_debuffs.stop()
	
	var rep_factor = clamp(float(player.reputation) / 100.0, 0.0, 1.0)
	var chance = pow(1.0 - rep_factor, 0.5) 
	var r = randf()
	if r >= 0 and r <= chance:
		await appear()
		make_debuff(Global.Debuff.values().pick_random())
		await disappear()
	else:
		timer_between_debuffs.start()

func _on_debuff_timer_timeout() -> void:
	print("Demon frees you from the debuff!")
	reset_debuffs()
	timer_between_debuffs.start()
