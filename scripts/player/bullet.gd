#bullet script
extends Area2D

@export var speed : int = 6000
@export var duration : float = 3
@export var damage : float = 1

@onready var duration_timer: Timer = $Duration


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	duration_timer.wait_time = duration
	duration_timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += transform.x * speed * delta
	
	
func _on_duration_timeout() -> void:
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.has_method("take_weapon_damage"):
		area.take_weapon_damage(damage)
		on_hit()

func on_hit() -> void:
	queue_free()
