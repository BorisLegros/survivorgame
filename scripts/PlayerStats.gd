class_name PlayerStats
extends Resource

signal health_changed(current	)
signal coin_changed(current)
signal player_died()

@export var fire_rate : float = 1
@export var speed : int = 1000
@export var max_health: int = 10
@export var INITIAL_COIN: int = 0

var current_health: float = max_health
var current_coin: float = INITIAL_COIN


func grab_coin(amount: float):
	current_coin += amount
	coin_changed.emit(current_coin)

func take_damage(amount: float):
	print("player hit")
	current_health -= amount
	health_changed.emit(current_health)
	
	if current_health <= 0:
		player_died.emit()
		
