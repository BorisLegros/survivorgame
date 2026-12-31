extends Node2D

@export var player_stats : PlayerStats
@export var player_inventory : PlayerInventory

@export var _player: PlayerNode
@export var _hud: HudPlayer
@export var _shop: ShopNode
@export var _inventory: InventoryNode

var _is_pause = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# setup Nodes
	_hud.setup(player_stats)
	_player.setup(player_stats)
	_shop.setup(player_stats, player_inventory)
	_inventory.setup(player_inventory)
	
	# signal
	player_stats.player_died.connect(_on_player_died)
	player_stats.lvl_changed.connect(_on_player_level_up)
	
	_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_pressed("Pause"): 
		_is_pause = !_is_pause
		get_tree().paused = _is_pause


# callback player_died
func _on_player_died(): 
	get_tree().paused = true
	
func _on_player_level_up(_new, _old):
	_is_pause = true
	get_tree().paused = _is_pause
