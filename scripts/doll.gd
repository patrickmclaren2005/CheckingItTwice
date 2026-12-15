class_name Doll
extends Toy

@export var hair:Sprite2D
@export var shirt:Sprite2D
@export var buttons:Array[Sprite2D]
@export var eyes:Array[Sprite2D]

func _ready() -> void:
	specifications["hair"] = -1
	specifications["shirt"] = -1
	specifications["buttons"] = [false, false]
	specifications["eyes"] = [-1, -1]

func create_hair(hair_colour:ToyBlueprints.DollHairs, img:CompressedTexture2D):
	add_value_to_spec("hair", hair_colour)
	hair.texture = img

func create_shirt(shirt_colour:ToyBlueprints.DollShirts, img:CompressedTexture2D):
	add_value_to_spec("shirt", shirt_colour)
	shirt.texture = img

func create_buttons(button_array:Array[bool]):
	if button_array.size() != 2:
		return
	add_value_to_spec("buttons", button_array)
	buttons[0].visible = button_array[0]
	buttons[1].visible = button_array[1]

func create_eyes(eye_array:Array[ToyBlueprints.DollEyeColours], img_array:Array[CompressedTexture2D]):
	if eye_array.size() != 2:
		return
	add_value_to_spec("eyes", eye_array)
	eyes[0].texture = img_array[0]
	eyes[1].texture = img_array[1]
