class_name MainMenu
extends Control

@export var battle_stage_scene: PackedScene
@export var bullet_generator_scene: PackedScene


func _on_survivor_button_pressed() -> void:
	get_tree().change_scene_to_packed(battle_stage_scene)


func _on_bullet_generator_button_pressed() -> void:
	get_tree().change_scene_to_packed(bullet_generator_scene)
