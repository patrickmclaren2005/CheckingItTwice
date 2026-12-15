class_name GeneratorManager
extends Node2D

@export_category("Generators")
@export var generators:Array[ToyGenerator]

@export_category("Generator Random Weights")
@export var gen_weights:PackedFloat32Array

var rng = RandomNumberGenerator.new()

func create_toy():
	var gen_index = rng.rand_weighted(gen_weights)
	generators[gen_index].create_toy()
