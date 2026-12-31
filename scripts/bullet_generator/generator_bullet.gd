# generator bullet script
class_name GeneratorBullet
extends Node2D

signal grid_exited(stats)

@export var step_duration: float = 0.3

var current_row: int = 0
var current_col: int = 0
var direction: int = 1 # 1 = gauche->droite, -1 = droite->gauche
var stats = {
	"damage": 10,
	"element": "none",
	"speed": 1.0
}

var _grid: FactoryGridNode


func setup(grid: FactoryGridNode) -> void:
	_grid = grid
	current_row = 0
	current_col = 0
	direction = 1
	_move_to_cell(0, 0)


func _move_to_cell(col: int, row: int) -> void:
	current_col = col
	current_row = row
	
	# Position visuelle : centre de la cellule
	var step = _grid.cell_size + _grid.cell_gap
	position = Vector2(
		col * step + _grid.cell_size / 2.0,
		row * step + _grid.cell_size / 2.0
	)
	
	_apply_module(_grid.grid_data[row][col])
	
	await get_tree().create_timer(step_duration).timeout
	
	var next_col = col + direction
	
	# Est-ce qu'on sort de la grille horizontalement ?
	if next_col >= _grid.grid_cols or next_col < 0:
		# Peut-on descendre ?
		if row + 1 < _grid.grid_rows:
			direction = -direction # on inverse le sens
			_move_to_cell(col, row + 1) # on descend d'une ligne, même colonne
		else:
			_on_exit_grid()
	else:
		_move_to_cell(next_col, row)


func _apply_module(type: String) -> void:
	match type:
		"red":
			stats["element"] = "fire"
			stats["damage"] *= 1.2
		"blue":
			stats["element"] = "ice"
			stats["speed"] *= 0.8
		"green":
			stats["damage"] += 5
		"yellow":
			stats["element"] = "lightning"
			stats["speed"] *= 1.1
		"empty":
			pass # aucun effet
	
	print("Col %d Row %d — module: %s — stats: %s" % [current_col, current_row, type, str(stats)])


func _on_exit_grid() -> void:
	print("Munition sortie — stats finales: ", stats)
	grid_exited.emit(stats)
	queue_free()
