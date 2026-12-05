extends Node2D

@export var gen_manager:GeneratorManager
@export var error_label:Label
@export var rules_label:Label
@export var success_text:String
@export var rulebook:Rulebook

func _ready() -> void:
	gen_manager.create_toy()
	show_rules()

func show_errors(errors:Array[String]):
	var error_list:String = ""
	for error in errors:
		error_list += " - " + error + "\n"
	error_label.text = error_list
	error_label.add_theme_color_override("font_color", Color.RED)

func show_success():
	error_label.text = success_text
	error_label.add_theme_color_override("font_color", Color.GREEN)

func show_rules():
	if rulebook == null:
		push_error("Error: Tried to parse rulebook but rulebook is null.")
		return
	rules_label.text = rulebook.get_rules_as_string()
