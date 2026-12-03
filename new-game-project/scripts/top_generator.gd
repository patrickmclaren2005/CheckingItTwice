class_name TopGenerator
extends Node2D

const TOP_SCENE = preload("res://scenes/top.tscn")

var rng = RandomNumberGenerator.new()

var bases = ToyBlueprints.TopBaseColors
var stripes = ToyBlueprints.TopStripeColors
var stripe_nums = ToyBlueprints.TopStripeNumbers

@export var base_gallery: Dictionary[int, CompressedTexture2D]
@export var base_weights: PackedFloat32Array
@export var stripe_gallery: Dictionary[int, CompressedTexture2D]
@export var stripe_num_weights: PackedFloat32Array
@export var stripe_color_weights: PackedFloat32Array

@export var rulebook:Rulebook
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_top()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func create_top():
	var base_index = rng.rand_weighted(base_weights)
	var top_base = bases.values()[base_index]
	var stripe_num_index = rng.rand_weighted(stripe_num_weights)
	var top_stripe_num = stripe_nums.values()[stripe_num_index]
	print("stripes: " + str(top_stripe_num))
	print("base: " + str(top_base))
	var top_stripes:Array[int] = []
	var top_stripe_tex:Array[CompressedTexture2D] = []
	
	if top_stripe_num != 0:
		for stripe in range(top_stripe_num):
			var stripe_index = rng.rand_weighted(stripe_color_weights)
			top_stripes.append(stripes.values()[stripe_index])
			top_stripe_tex.append(stripe_gallery[top_stripes[stripe]])
	
	if not base_gallery.has(top_base):
		push_error("Missing texture for base enum: %s" % top_base)
		return
	
	# initailize the top
	var new_spinning_top:Top = TOP_SCENE.instantiate()
	new_spinning_top.create_base(top_base, base_gallery[top_base])
	new_spinning_top.create_stripes(top_stripe_num, top_stripes, top_stripe_tex)
	call_deferred("add_child", new_spinning_top)
	
	var result:bool = rulebook.check_rules(Rulebook.RulebookCategories.SPINNING_TOP, new_spinning_top)
	new_spinning_top.approved = result


func _on_area_2d_create_top() -> void:
	create_top()
