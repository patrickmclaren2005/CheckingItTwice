extends Node2D

@export var top_generator:TopGenerator
@export var robot_generator:RobotGenerator
@export var error_label:Label
@export var success_text:String

func create_top():
	print("creating new top")
	top_generator.create_top()

func create_robot():
	robot_generator.create_robot()

func show_errors(errors:Array[String]):
	var error_list:String = ""
	for error in errors:
		error_list = " - " + error + "\n"
	error_label.text = error_list
	error_label.add_theme_color_override("font_color", Color.RED)

func show_success():
	error_label.text = success_text
	error_label.add_theme_color_override("font_color", Color.GREEN)
