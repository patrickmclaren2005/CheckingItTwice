class_name Desk
extends Node2D

@export var gen_manager:GeneratorManager
@export var error_label:Label
@export var rules_label:RichTextLabel
@export var success_text:String
@export var rulebook:Rulebook
@export var lifebar:LifeBar

func _ready() -> void:
	PlayerStatus.new_score = 0
	lifebar.zero_life.connect(game_over)
	gen_manager.create_toy()
	show_rules()

func show_errors(errors:Array[String]):
	var error_list:String = ""
	for error in errors:
		error_list += " - " + error + "\n"
	error_label.text = error_list
	error_label.add_theme_color_override("font_color", Color.RED)
	lifebar.remove_life()
	if lifebar.current_life > 0:
		gen_manager.create_toy()

func show_success():
	PlayerStatus.add_to_score()
	error_label.text = success_text
	error_label.add_theme_color_override("font_color", Color.GREEN)
	gen_manager.create_toy()

func show_rules():
	if rulebook == null:
		push_error("Error: Tried to parse rulebook but rulebook is null.")
		return
	rules_label.text = rulebook.get_rules_as_string()

func game_over():
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
