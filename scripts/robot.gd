class_name Robot
extends Toy

@export var base_sprite:Sprite2D
@export var eye_sprite:Sprite2D
@export var antenna_top_sprite:Sprite2D
@export var antenna_left_sprite:Sprite2D
@export var antenna_right_sprite:Sprite2D

func _init() -> void:
	specifications["base_color"] = -1
	specifications["eye_color"] = -1
	specifications["antenna"] = []
	specifications["antenna_num"] = -1

func create_base(base:ToyBlueprints.RobotBaseColors, base_img:CompressedTexture2D):
	add_value_to_spec("base_color", base)
	base_sprite.texture = base_img

func create_eyes(eyes:ToyBlueprints.RobotEyeColors, eye_img:CompressedTexture2D):
	add_value_to_spec("eye_color", eyes)
	eye_sprite.texture = eye_img

func create_antenna(antenna_array:Array[bool], antenna_num:int):
	add_value_to_spec("antenna", antenna_array)
	add_value_to_spec("antenna_num", antenna_num)
	if antenna_array.size() < 3:
		push_error("Error: Antenna array is not large enough at a size of " + str(antenna_array.size()))
		return
	
	antenna_left_sprite.visible = antenna_array[0]
	antenna_top_sprite.visible = antenna_array[1]
	antenna_right_sprite.visible = antenna_array[2]
