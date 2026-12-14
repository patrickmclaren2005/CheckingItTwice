class_name GeneratorManager
extends Node2D

@export_category("Generators")
@export var top_gen:TopGenerator
@export var robot_gen:RobotGenerator
@export var jack_gen:JackGenerator

@export_category("Generator Random Weights")
@export var gen_weights:PackedFloat32Array

var rng = RandomNumberGenerator.new()

func _ready():
	if top_gen == null:
		push_warning("Warning: Top Generator is null. Assigning...")
		top_gen = $top_generator
	if robot_gen == null:
		push_warning("Warning: Robot Generator is null. Assigning...")
		robot_gen = $robot_generator
	if jack_gen == null:
		push_warning("Warning: Jack Geneator is null. Assigning...")
		jack_gen = $jack_generator

func create_top():
	top_gen.create_top()

func create_robot():
	robot_gen.create_robot()

func create_jack():
	jack_gen.create_jack()

func create_toy():
	print("CREATING TOY")
	var random_gen = rng.rand_weighted(gen_weights)
	match random_gen:
		0:
			create_top()
			return
		1:
			create_robot()
			return
		2:
			create_jack()
			return
