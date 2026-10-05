# player script
extends CharacterBody2D


@export var bullet : PackedScene

var _scene : Node2D
var _velocity : Vector2
var _screen_size : Vector2 # Size of the game window.	
var _stats : PlayerStats

@onready var _fire_rate_timer := $fireRate

# init des stats
func setup(stats: PlayerStats)-> void:
	_stats = stats
	
	# game play settings
	_fire_rate_timer.wait_time = _stats.fire_rate
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# scene settings
	_scene = get_tree().current_scene
	_screen_size = get_viewport_rect().size * 2
	
	
# lancement du jeu
func play():
		_fire_rate_timer.start() 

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
		_velocity = _velocity.normalized() * _stats.speed
		
func _on_fire_rate_timeout() -> void:
	var hot = bullet.instantiate()
	_scene.add_child(hot)
	hot.global_position = global_position
	hot.global_rotation = global_rotation
	
func add_coin(amount: float):
	_stats.grab_coin(amount)
	
func take_mob_damage(amount: float) -> void:
	print("DAMMMMAMGE")
	_stats.take_damage(amount)
