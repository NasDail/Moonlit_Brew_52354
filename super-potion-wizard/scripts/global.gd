extends Node

enum PlayerState {
	IDLE,
	WALK,
	COOK,
	REPORTING
}

enum Debuff {
	BLACK_AND_WHITE,
	BLUR,
	LOSE_MONEY,
	ONE_HAND
}

enum ClientState {
	BEFORE_ORDER,
	WAITING_ORDER,
	GOT_ORDER,
}

var time_per_order: float = 40.0
var final_average_reputation: float = 0.0
