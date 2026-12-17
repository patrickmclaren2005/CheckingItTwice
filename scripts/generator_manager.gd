class_name GeneratorManager
extends Node2D

@export_category("TEST ONLY")
@export var disable_top:bool
@export var disable_robot:bool
@export var disable_jack:bool
@export var disable_doll:bool

@export_category("Generators")
@export var generators:Array[ToyGenerator]

@export_category("Generator Random Weights")
@export var gen_weights:PackedFloat32Array

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	set_tests()

func set_tests():
	if disable_top:
		gen_weights[0] = 0
	if disable_robot:
		gen_weights[1] = 0
	if disable_jack:
		gen_weights[2] = 0
	if disable_doll:
		gen_weights[3] = 0

func create_toy():
	var gen_index = rng.rand_weighted(gen_weights)
	generators[gen_index].create_toy()
