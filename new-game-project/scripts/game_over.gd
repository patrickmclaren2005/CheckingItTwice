extends Control

@export var menu:PackedScene
@export var return_button:Button

@export var score_label:Label

func _ready() -> void:
	return_button.pressed.connect(return_to_menu)
	set_score_label()

func return_to_menu():
	PlayerStatus.reset()
	get_tree().change_scene_to_packed(menu)

func set_score_label():
	score_label.text = "Score: "
	score_label.text += str(PlayerStatus.new_score)
	if PlayerStatus.achieved_new_score:
		score_label.text += " (NEW HIGH SCORE!)"
