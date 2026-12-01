extends Node2D

@export var top_generator:TopGenerator

func create_top():
	print("creating new top")
	top_generator.create_top()
