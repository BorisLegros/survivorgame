class_name ModulePickerNode
extends Node2D

const MODULES = {
	"red":    Color(0.85, 0.3, 0.3, 1.0),
	"blue":   Color(0.3, 0.5, 0.9, 1.0),
	"green":  Color(0.3, 0.75, 0.4, 1.0),
	"yellow": Color(0.9, 0.8, 0.2, 1.0),
}

@export var module_gap: int = 10 # espace entre les modules

var _grid: FactoryGridNode


func setup(grid: FactoryGridNode) -> void:
	_grid = grid


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var x = 0
	for type in MODULES.keys():
		var module = DraggableModule.new()
		add_child(module)
		module.setup(type, MODULES[type], Vector2(x, 0))
		module.module_dropped.connect(_on_module_dropped)
		x += DraggableModule.SIZE + module_gap


# callback module_dropped
func _on_module_dropped(type: String, global_pos: Vector2) -> void:
	if _grid:
		_grid.place_module(type, global_pos)
