# player script
extends Area2D

@export var bullet : PackedScene
@export var fire_rate : float = 1

var _scene : Node2D
var _current_coin: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$fireRate.wait_time = fire_rate
	$fireRate.start() 
	_scene = get_tree().current_scene

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())

func _on_fire_rate_timeout() -> void:
	var hot = bullet.instantiate()
	_scene.add_child(hot)
	hot.global_position = global_position
	hot.global_rotation = global_rotation

func add_coin(value: int) -> void:
	_current_coin += value
