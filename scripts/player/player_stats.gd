class_name PlayerStats
extends Resource

signal player_died()
signal health_changed(current, old)
signal max_health_changed(current, old)
signal coin_changed(current, old)
signal fire_rate_changed(current, old)
signal speed_changed(current, old)
signal xp_changed(current, old)

@export var FIRE_RATE : float = 1
@export var SPEED : int = 400
@export var MAX_HEALTH: int = 10
@export var INITIAL_COIN: int = 1000
@export var ITEM_IN_SHOP: int = 3
@export var XP_AMOUNT: int = 0 

var current_health: float = MAX_HEALTH:
	set(new_):
		health_changed.emit(new_, current_health)
		current_health = new_
		
var current_max_health: int = MAX_HEALTH:
	set(new_):
		max_health_changed.emit(new_, current_max_health)
		current_max_health = new_

var current_coin: int = INITIAL_COIN:
	set(new_):
		coin_changed.emit(new_, current_coin)
		current_coin = new_
	
		
var fire_rate: float = FIRE_RATE:
	set(new_):
		fire_rate_changed.emit(new_, fire_rate)
		fire_rate = new_
		
var speed: float = SPEED:
	set(new_):
		speed_changed.emit(new_, speed)
		speed = new_

var item_in_shop: int = ITEM_IN_SHOP:
	set(new_):
		item_in_shop = new_

var current_xp: int = XP_AMOUNT:
	set(new_):
		xp_changed.emit(new_, current_xp)
		current_xp = new_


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
		
