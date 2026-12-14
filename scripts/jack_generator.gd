class_name JackGenerator
extends Node2D

const JACK_SCENE = preload("res://scenes/jack.tscn")

var rng = RandomNumberGenerator.new()

var bodies = ToyBlueprints.JackColors
var hats = ToyBlueprints.JackColors
var boxes = ToyBlueprints.JackColors

@export_category("Boxes")
@export var box_gallery:Dictionary[int, CompressedTexture2D]
@export var box_weights:PackedFloat32Array

@export_category("Hats")
@export var hat_gallery:Dictionary[int, CompressedTexture2D]
@export var hat_weights:PackedFloat32Array

@export_category("Bodies")
@export var body_gallery:Dictionary[int, CompressedTexture2D]
@export var body_weights:PackedFloat32Array

@export_category("Crank")
@export var chance_of_crank:float = 0.5

@export_category("Misc")
@export var rulebook:Rulebook

func create_jack():
	var box_index = rng.rand_weighted(box_weights)
	var hat_index = rng.rand_weighted(hat_weights)
	var body_index = rng.rand_weighted(body_weights)
	
	var box_base = boxes.values()[box_index]
	var hat_base = hats.values()[hat_index]
	var body_base = bodies.values()[body_index]
	var crank_presence:bool = randf() < chance_of_crank
	
	var new_jack:Jack = JACK_SCENE.instantiate()
	new_jack.create_box(box_base, box_gallery[box_index])
	new_jack.create_body(body_base, body_gallery[body_index])
	new_jack.create_hat(hat_base, hat_gallery[hat_index])
	new_jack.create_crank(crank_presence)
	
	new_jack.position.x += rng.randf_range(-10.0, 10.0)
	new_jack.position.y += rng.randf_range(-10.0, 10.0)
	
	call_deferred("add_child", new_jack)
	
	var result:bool = rulebook.check_rules(Rulebook.RulebookCategories.JACKINTHEBOX, new_jack)
	new_jack.approved = result
