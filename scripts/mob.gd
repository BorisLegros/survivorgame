# mob script
extends Area2D

@export var speed : float = 6000
@export var max_health: int = 1
@export var current_health: float
@export var damage: float = 1

var _target : Node
var _scene : Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_health = max_health
	_target = get_tree().current_scene.find_child("Player")
	look_at(_target.global_position)
	_scene = get_tree().current_scene


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _target: 
		look_at(_target.global_position)
		
	position += transform.x * speed * delta
	
func _on_area_entered(area: Area2D) -> void:
	print(area.get_parent().has_method('take_mob_damage'))
	if area.get_parent().has_method("take_mob_damage"):
		area.get_parent().take_mob_damage(damage)
		

func take_weapon_damage(damage: float) -> void:
	current_health -= damage
	if current_health <= 0:
		current_health = 0
		died()
	
	
func died() -> void:
	var coins = preload("res://scenes/coin.tscn").instantiate()
	_scene.add_child.call_deferred(coins)
	coins.set_deferred("global_position", global_position)
	
	queue_free()
