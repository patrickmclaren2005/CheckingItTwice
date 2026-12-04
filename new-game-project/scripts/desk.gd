extends Node2D

@export var gen_manager:GeneratorManager
@export var error_label:Label
@export var success_text:String

func _ready() -> void:
	gen_manager.create_toy()

func show_errors(errors:Array[String]):
	var error_list:String = ""
	for error in errors:
		error_list = " - " + error + "\n"
	error_label.text = error_list
	error_label.add_theme_color_override("font_color", Color.RED)

func show_success():
	error_label.text = success_text
	error_label.add_theme_color_override("font_color", Color.GREEN)
