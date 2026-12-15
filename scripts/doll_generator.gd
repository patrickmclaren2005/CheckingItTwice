class_name DollGenerator
extends ToyGenerator

const DOLL_SCENE = preload("res://scenes/doll.tscn")

var hairs = ToyBlueprints.DollHairs
var shirts = ToyBlueprints.DollShirts
var eyes = ToyBlueprints.DollEyeColours
var buttons = ToyBlueprints.DollButtonNum

@export_category("Hair")
@export var hair_gallery:Dictionary[int, CompressedTexture2D]
@export var hair_weights:PackedFloat32Array

@export_category("Shirts")
@export var shirt_gallery:Dictionary[int, CompressedTexture2D]
@export var shirt_weights:PackedFloat32Array

@export_category("Buttons")
@export var button_weights:PackedFloat32Array

@export_category("Eyes")
@export var left_eye_gallery:Dictionary[int, CompressedTexture2D]
@export var left_eye_weights:PackedFloat32Array
@export var right_eye_gallery:Dictionary[int, CompressedTexture2D]
@export var right_eye_weights:PackedFloat32Array
@export var same_eye_chance:float = 0.5

@export_category("Misc")
@export var rulebook:Rulebook

func create_toy():
	var hair_index = rng.rand_weighted(hair_weights)
	var shirt_index = rng.rand_weighted(shirt_weights)
	var button_index = rng.rand_weighted(button_weights)
	var left_eye_index = rng.rand_weighted(left_eye_weights)
	var right_eye_index = rng.rand_weighted(right_eye_weights)
	var same_eye:bool = randf() > same_eye_chance
	if same_eye:
		right_eye_index = left_eye_index
	
	var hair_base = hairs.values()[hair_index]
	var shirt_base = shirts.values()[shirt_index]
	var left_eye_base = eyes.values()[left_eye_index]
	var right_eye_base = eyes.values()[right_eye_index]
	
	var new_doll:Doll = DOLL_SCENE.instantiate()
	new_doll.create_hair(hair_base, hair_gallery[hair_index])
	new_doll.create_shirt(shirt_base, shirt_gallery[shirt_index])
	
	var button_array:Array[bool] = [false, false]
	if button_index != 0:
		for b in range(button_index):
			button_array[b] = true
		button_array.shuffle()
	new_doll.create_buttons(button_array)
	
	var eye_array:Array[ToyBlueprints.DollEyeColours] = [left_eye_base, right_eye_base]
	var eye_img_array:Array[CompressedTexture2D] = [left_eye_gallery[left_eye_index], right_eye_gallery[right_eye_index]]
	new_doll.create_eyes(eye_array, eye_img_array)
	
	new_doll.position.x += rng.randf_range(-10.0, 10.0)
	new_doll.position.y += rng.randf_range(-10.0, 10.0)
	
	call_deferred("add_child", new_doll)
	
	var result:bool = rulebook.check_rules(Rulebook.RulebookCategories.DOLL, new_doll)
	new_doll.approved = result
