# player script
extends Area2D

@export var bullet : PackedScene
@export var fire_rate : float = 1
@export var speed : int = 1000
@export var MAX_HEALTH: int = 10	

var _scene : Node2D
var _current_coin: int = 0
var _velocity : Vector2
var _screen_size : Vector2 # Size of the game window.
var _current_health : float = MAX_HEALTH

@onready var _pdv_bar = get_node("HUD/VBoxContainer/pdvLayout")
@onready var _coin_bar = get_node("HUD/VBoxContainer/coinLayout")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# scene settings
	_scene = get_tree().current_scene
	_screen_size = get_viewport_rect().size * 2
	
	# game play settings
	$fireRate.wait_time = fire_rate
	$fireRate.start() 
	
	# HUD settings
	_pdv_bar.initiate_with_max("Pdv : ", _current_health, MAX_HEALTH)
	_coin_bar.initiate_only_value("Or : ", _current_coin)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# rotate
	look_at(get_global_mouse_position())
	
	# move
	position += _velocity * delta
	position = position.clamp(Vector2.ZERO, _screen_size)
	
	# debug
	#print(_current_h<ealth) 
	
func _unhandled_input(_event: InputEvent) -> void:
	_velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		_velocity.x += 1
	if Input.is_action_pressed("move_left"):
		_velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		_velocity.y += 1
	if Input.is_action_pressed("move_up"):
		_velocity.y -= 1

	if _velocity.length() > 0:
		_velocity = _velocity.normalized() * speed
		
func _on_fire_rate_timeout() -> void:
	var hot = bullet.instantiate()
	_scene.add_child(hot)
	hot.global_position = global_position
	hot.global_rotation = global_rotation

func add_coin(value: int) -> void:
	_current_coin += value
	_coin_bar.increase_value(_current_coin)
	
func take_mob_damage(value: float) -> void:
	print("player hit")
	_current_health -= value
	_pdv_bar.decrease_value(_current_health)
	
	if _current_health <= 0:
			died()
			
func died() -> void:
	queue_free()
	get_tree().paused = true
