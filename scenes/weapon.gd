class_name Weapon
extends Sprite2D


@export var bullet : PackedScene

var _scene : Node2D
var _stats : PlayerStats
@onready var _fire_rate_timer := $fireRate
			

# init des stats
func setup(stats: PlayerStats)-> void:

	_stats = stats
	print("coucou")
	
	# game play settings
	_fire_rate_timer.wait_time = 1/_stats.fire_rate
	_stats.fire_rate_changed.connect(func(v): _fire_rate_timer.wait_time = 1/v)
	
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_scene = get_tree().current_scene
	

# lancement du jeu
func play():
		_fire_rate_timer.start() 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_fire_rate_timeout() -> void:
	var hot = bullet.instantiate()
	_scene.add_child(hot)
	hot.global_position = global_position
	hot.global_rotation = global_rotation
	
	
