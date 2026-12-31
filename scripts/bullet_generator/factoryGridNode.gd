class_name FactoryGridNode
extends Node2D

signal bullet_exited(stats)

# Couleurs disponibles pour les modules (placeholder)
const MODULE_COLORS = {
	"empty":   Color(0.15, 0.15, 0.2, 1.0),
	"red":     Color(0.85, 0.3, 0.3, 1.0),
	"blue":    Color(0.3, 0.5, 0.9, 1.0),
	"green":   Color(0.3, 0.75, 0.4, 1.0),
	"yellow":  Color(0.9, 0.8, 0.2, 1.0),
}

@export var bullet_scene: PackedScene
@export var spawn_delay: float = 1
@export var cell_size: int = 64 # taille d'une cellule en pixels
@export var cell_gap: int = 2 # espace entre les cellules
@export var grid_cols: int = 8
@export var grid_rows: int = 5

# La grille : tableau 2D stockant le type de module dans chaque cellule
var grid_data: Array = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_init_grid()
	_build_cells()


# lancement du jeu
func play() -> void:
	await get_tree().create_timer(spawn_delay).timeout
	spawn_bullet()


# Appelé quand on clique sur une cellule
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var cell = _get_cell_at(get_local_mouse_position())
		if cell != Vector2i(-1, -1):
			_cycle_module(cell.x, cell.y)


# Initialise la structure de données
func _init_grid() -> void:
	grid_data = []
	for row in range(grid_rows):
		var row_data = []
		for col in range(grid_cols):
			row_data.append("empty")
		grid_data.append(row_data)


# Instancie les nœuds visuels pour chaque cellule
func _build_cells() -> void:
	for row in range(grid_rows):
		for col in range(grid_cols):
			_create_cell(col, row)


func _create_cell(col: int, row: int) -> void:
	var cell = Node2D.new()
	cell.name = "Cell_%d_%d" % [col, row]
	add_child(cell)
	
	# Position de la cellule
	var step = cell_size + cell_gap
	cell.position = Vector2(col * step, row * step)
	
	# Fond coloré (ColorRect)
	var rect = ColorRect.new()
	rect.size = Vector2(cell_size, cell_size)
	rect.color = MODULE_COLORS["empty"]
	cell.add_child(rect)


# Renvoie la cellule (col, row) sous la position locale, ou (-1, -1) s'il n'y en a pas
func _get_cell_at(local_pos: Vector2) -> Vector2i:
	var step = cell_size + cell_gap
	var col = int(local_pos.x / step)
	var row = int(local_pos.y / step)
	
	# Vérifie qu'on est bien dans les limites de la grille
	if col >= 0 and col < grid_cols and row >= 0 and row < grid_rows:
		# Vérifie qu'on est dans la cellule et pas dans le gap
		var local_in_cell = Vector2(int(local_pos.x) % step, int(local_pos.y) % step)
		if local_in_cell.x < cell_size and local_in_cell.y < cell_size:
			return Vector2i(col, row)
	
	return Vector2i(-1, -1)


# Cycle entre les types de modules pour tester
func _cycle_module(col: int, row: int) -> void:
	var types = MODULE_COLORS.keys()
	var idx = types.find(grid_data[row][col])
	
	grid_data[row][col] = types[(idx + 1) % types.size()]
	_refresh_cell(col, row)


# Met à jour la couleur visuelle d'une cellule
func _refresh_cell(col: int, row: int) -> void:
	var cell = get_node("Cell_%d_%d" % [col, row])
	if cell:
		var rect = cell.get_child(0) as ColorRect
		rect.color = MODULE_COLORS[grid_data[row][col]]


func place_module(type: String, global_pos: Vector2) -> void:
	# Convertit la position globale en position locale à la grille
	var cell = _get_cell_at(to_local(global_pos))
	if cell != Vector2i(-1, -1):
		grid_data[cell.y][cell.x] = type
		_refresh_cell(cell.x, cell.y)


func spawn_bullet() -> void:
	var bullet = bullet_scene.instantiate()
	add_child(bullet)
	bullet.grid_exited.connect(_on_bullet_grid_exited)
	bullet.setup(self)


# callback grid_exited : la munition est sortie, on en relance une à l'entrée
func _on_bullet_grid_exited(stats: Dictionary) -> void:
	bullet_exited.emit(stats)
	spawn_bullet()
