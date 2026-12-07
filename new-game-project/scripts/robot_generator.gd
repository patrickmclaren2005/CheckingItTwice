class_name RobotGenerator
extends Node2D

const ROBOT_SCENE = preload("res://scenes/robot.tscn")

var rng = RandomNumberGenerator.new()

var bases = ToyBlueprints.RobotBaseColors
var eyes = ToyBlueprints.RobotEyeColors
var antenna = ToyBlueprints.RobotAntennaNumbers

@export_category("Bases")
@export var robot_base_gallery:Dictionary[int, CompressedTexture2D]
@export var base_weights:PackedFloat32Array

@export_category("Eyes")
@export var eye_gallery:Dictionary[int, CompressedTexture2D]
@export var eye_weights:PackedFloat32Array

@export_category("Antenna")
@export var antenna_num_weights:PackedFloat32Array

@export_category("Misc")
@export var rulebook:Rulebook

func create_robot():
	var base_index = rng.rand_weighted(base_weights)
	var robot_base = bases.values()[base_index]
	var eye_index = rng.rand_weighted(eye_weights)
	var robot_eyes = eyes.values()[eye_index]
	var antenna_num_index = rng.rand_weighted(antenna_num_weights)
	
	var antenna_array:Array[bool] = [false, false, false]
	for i in range(antenna_num_index):
		antenna_array[i] = true
	antenna_array.shuffle()
	
	var new_robot:Robot = ROBOT_SCENE.instantiate()
	print("robot base: " + str(robot_base))
	new_robot.create_base(robot_base, robot_base_gallery[robot_base])
	new_robot.create_eyes(robot_eyes, eye_gallery[robot_eyes])
	new_robot.create_antenna(antenna_array, antenna_num_index)
	new_robot.position.x += rng.randf_range(-10.0, 10.0)
	new_robot.position.y += rng.randf_range(-10.0, 10.0)
	call_deferred("add_child", new_robot)
	
	var result:bool = rulebook.check_rules(Rulebook.RulebookCategories.ROBOT, new_robot)
	new_robot.approved = result
