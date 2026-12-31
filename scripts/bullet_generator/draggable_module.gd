class_name DraggableModule
extends Node2D

signal module_dropped(type, global_pos)

const SIZE = 64

var module_type: String = "empty"
var color: Color = Color.WHITE

var _is_dragging: bool = false
var _drag_offset: Vector2 = Vector2.ZERO
var _origin_position: Vector2 = Vector2.ZERO # position de repos dans la palette


func setup(type_: String, color_: Color, position_: Vector2) -> void:
	module_type = type_
	color = color_
	_origin_position = position_
	position = position_


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _is_dragging:
		global_position = get_global_mouse_position() - _drag_offset


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			# Vérifie si le clic est sur ce module
			var local = to_local(get_global_mouse_position())
			if Rect2(Vector2.ZERO, Vector2(SIZE, SIZE)).has_point(local):
				_is_dragging = true
				_drag_offset = local
				z_index = 10 # passe au dessus des autres
		elif _is_dragging:
			_is_dragging = false
			z_index = 0
			module_dropped.emit(module_type, get_global_mouse_position())
			# Retourne à sa position d'origine
			position = _origin_position


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(SIZE, SIZE)), color, true, -1)
	draw_rect(Rect2(Vector2.ZERO, Vector2(SIZE, SIZE)), color.lightened(0.3), false, 1.5)
