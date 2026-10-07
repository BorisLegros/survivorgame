extends Area2D

@export var value: int = 2
var collected: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	if collected: return
	collected = true
	
	if area.get_parent().has_method("add_coin"):
		area.get_parent().add_coin(value)
	on_pick()
	

func on_pick() -> void:
	queue_free()
