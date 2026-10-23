class_name Player
extends CharacterBody2D


@export var bullet : PackedScene


var _scene : Node2D
var _screen_size : Vector2 # Size of the game window.	
var _stats : PlayerStats

@onready var _fire_rate_timer := $fireRate


# init des stats
func setup(stats: PlayerStats)-> void:
	print("coucou")
	print(stats)
	_stats = stats
	
	# game play settings
	_fire_rate_timer.wait_time = 1/_stats.fire_rate
	_stats.fire_rate_changed.connect(func(v): _fire_rate_timer.wait_time = 1/v)
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# scene settings
	_scene = get_tree().current_scene
	_screen_size = get_viewport_rect().size * 2
	motion_mode = MOTION_MODE_FLOATING  # vue du dessus
	
# lancement du jeu
func play():
		_fire_rate_timer.start() 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# rotate
	look_at(get_global_mouse_position())
	
	# move
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * _stats.speed
	
	move_and_slide()
	position = position.clamp(Vector2.ZERO, _screen_size)
	
	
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
