extends Path2D

@onready var spawn_path: PathFollow2D = $PathFollow2D

@export var mob_scene: PackedScene
@export var spawn_delay: float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	$Timer.wait_time = spawn_delay
	$Timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	# instantiate mob
	var mob = mob_scene.instantiate()
	add_child(mob)
	
	# spawn location
	spawn_path.progress_ratio = randf()
	print(spawn_path.global_position)
	
	mob.position = spawn_path.global_position
	
