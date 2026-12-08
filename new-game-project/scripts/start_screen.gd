extends Control

@export var start_button:Button
@export var game_scene:PackedScene

@export var score_label:Label

func _ready() -> void:
	start_button.pressed.connect(start_pressed)
	change_score(PlayerStatus.high_score)

func start_pressed():
	get_tree().change_scene_to_packed(game_scene)

func change_score(score:int):
	score_label.text = str(score)
