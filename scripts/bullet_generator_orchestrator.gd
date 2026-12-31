extends Node2D

@export var _factory_grid: FactoryGridNode
@export var _module_picker: ModulePickerNode
@export var _stats_label: Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# setup Nodes
	_module_picker.setup(_factory_grid)
	_factory_grid.bullet_exited.connect(_on_bullet_exited)
	
	# place la palette sous la grille
	var grid_height = _factory_grid.grid_rows * (_factory_grid.cell_size + _factory_grid.cell_gap)
	_module_picker.position = Vector2(0, grid_height + 20)
	
	# place le texte des stats à droite de la grille
	var grid_width = _factory_grid.grid_cols * (_factory_grid.cell_size + _factory_grid.cell_gap)
	_stats_label.position = Vector2(grid_width + 20, 10)
	
	_factory_grid.play()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Menu"):
		_back_to_menu()


# callback bullet_exited : affiche les stats de la dernière munition sortie
func _on_bullet_exited(stats: Dictionary) -> void:
	_stats_label.text = "Dernière munition\nDégâts : %.1f\nÉlément : %s\nVitesse : %.2f" % [
		stats["damage"], stats["element"], stats["speed"]
	]


# retour au menu principal
func _back_to_menu() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
