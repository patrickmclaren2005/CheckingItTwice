class_name Jack
extends Toy

@export var box:Sprite2D
@export var body:Sprite2D
@export var hat:Sprite2D
@export var crank:Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	specifications["box_colour"] = -1
	specifications["body_colour"] = -1
	specifications["crank"] = false
	specifications["hat_colour"] = -1

func create_box(box_colour:ToyBlueprints.JackColors, img:CompressedTexture2D):
	add_value_to_spec("box_colour", box_colour)
	box.texture = img

func create_body(body_colour:ToyBlueprints.JackColors, img:CompressedTexture2D):
	add_value_to_spec("body_colour", body_colour)
	body.texture = img

func create_hat(hat_colour:ToyBlueprints.JackColors, img:CompressedTexture2D):
	add_value_to_spec("hat_colour", hat_colour)
	hat.texture = img

func create_crank(crank_visible:bool):
	add_value_to_spec("crank", crank_visible)
	crank.visible = crank_visible
