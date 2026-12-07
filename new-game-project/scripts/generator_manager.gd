class_name GeneratorManager
extends Node2D

@export_category("Generators")
@export var top_gen:TopGenerator
@export var robot_gen:RobotGenerator

var rng = RandomNumberGenerator.new()

func _ready():
	if top_gen == null:
		push_warning("Warning: Top Generator is null. Assigning...")
		top_gen = $top_generator
	if robot_gen == null:
		push_warning("Warning: Robot Generator is null. Assigning...")
		robot_gen = $robot_generator

func create_top():
	top_gen.create_top()

func create_robot():
	robot_gen.create_robot()

func create_toy():
	print("CREATING TOY")
	var random_gen = rng.randi_range(0, 1)
	match random_gen:
		0:
			create_top()
			return
		1:
			create_robot()
			return
