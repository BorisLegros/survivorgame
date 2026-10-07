extends Node2D

@export var player_stats : PlayerStats

@onready var _player = $Player
@onready var _hud = $HUD

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# setup Nodes
	_hud.setup(player_stats)
	_player.setup(player_stats)
	
	# signal
	player_stats.player_died.connect(_on_player_died)
	
	_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# callback player_died
func _on_player_died(): 
	get_tree().paused = true
