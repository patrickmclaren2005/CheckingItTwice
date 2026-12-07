extends Control

@export var start_button:Button
@export var game_scene:PackedScene

func _ready() -> void:
	start_button.pressed.connect(start_pressed)

func start_pressed():
	get_tree().change_scene_to_packed(game_scene)
