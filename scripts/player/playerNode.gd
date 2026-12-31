class_name PlayerNode
extends CharacterBody2D


@export var bullet : PackedScene
@export var weapon : Weapon

var _scene : Node2D
var _screen_size : Vector2 # Size of the game window.	
var _stats : PlayerStats

@onready var pickup_range := $PickupBox

# init des stats
func setup(stats: PlayerStats)-> void:

	_stats = stats

	weapon.setup(_stats)
	
	pickup_range.scale = Vector2.ONE * _stats.current_pickup_range
	_stats.pickup_range_changed.connect(_on_pickup_range_change)
	

	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# scene settings
	_scene = get_tree().current_scene
	_screen_size = get_viewport_rect().size * 2
	motion_mode = MOTION_MODE_FLOATING  # vue du dessus
	
# lancement du jeu
func play():
	weapon.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# rotate
	look_at(get_global_mouse_position())
	
	# move
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * _stats.speed
	
	move_and_slide()
	position = position.clamp(Vector2.ZERO, _screen_size/2)
	
	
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
	
func _on_pickup_range_change(new_: float, old_: float):
	pickup_range.scale = Vector2.ONE * new_
	print("range : ", new_)
