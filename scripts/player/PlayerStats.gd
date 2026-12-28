class_name PlayerStats
extends Resource

signal health_changed(current)
signal max_health_changed(current)
signal coin_changed(current)
signal fire_rate_changed(current)
signal speed_changed(current)
signal player_died()

@export var FIRE_RATE : float = 1
@export var SPEED : int = 400
@export var MAX_HEALTH: int = 10
@export var INITIAL_COIN: int = 100
@export var ITEM_IN_SHOP: int = 3

var current_health: float = MAX_HEALTH:
	set(new_helath):
		current_health = new_helath
		health_changed.emit(new_helath)
		
var current_max_health: int = MAX_HEALTH:
	set(new_max_helath):
		current_max_health = new_max_helath
		max_health_changed.emit(new_max_helath)

var current_coin: int = INITIAL_COIN:
	set(new_coin):
		current_coin = new_coin	
		coin_changed.emit(new_coin)
	
		
var fire_rate: float = FIRE_RATE:
	set(new_fire_rate):
		fire_rate = new_fire_rate
		fire_rate_changed.emit(new_fire_rate)
		
var speed: float = SPEED:
	set(new_speed):
		speed = new_speed
		speed_changed.emit(new_speed)

var item_in_shop: int = ITEM_IN_SHOP:
	set(new_item_number):
		item_in_shop = new_item_number




func improve_stat(target: String, value: float):
	set(target, get(target) + value)

func grab_coin(amount: int):
	current_coin += amount
	
func spend_coin(amount: int) -> bool: 
	if current_coin < amount:
		print("not enough coin")
		return false
	
	current_coin -= amount
	return true

func take_damage(amount: float):
	current_health -= amount
	
	if current_health <= 0:
		player_died.emit()
		
