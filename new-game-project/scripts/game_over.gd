extends Control

@export var menu:PackedScene
@export var return_button:Button

func _ready() -> void:
	return_button.pressed.connect(return_to_menu)

func return_to_menu():
	get_tree().change_scene_to_packed(menu)
