class_name Top
extends Toy

@export var base_sprite:Sprite2D
@export var top_stripe:Sprite2D
@export var mid_stripe:Sprite2D
@export var bot_stripe:Sprite2D

func _init() -> void:
	specifications["base_color"] = -1
	specifications["stripe_number"] = -1
	specifications["stripe_color"] = []

func create_base(base:ToyBlueprints.TopBaseColors, base_img:CompressedTexture2D):
	add_value_to_spec("base_color", base)
	base_sprite.texture = base_img

func create_stripes(num:int, colors:Array, tex_colors:Array):
	add_value_to_spec("stripe_number", num)
	add_value_to_spec("stripe_color", colors)
	if num == 1:
		mid_stripe.texture = tex_colors[0]
	elif num == 2:
		top_stripe.texture = tex_colors[0]
		bot_stripe.texture = tex_colors[1]
	elif num == 3:
		top_stripe.texture = tex_colors[0]
		mid_stripe.texture = tex_colors[1]
		bot_stripe.texture = tex_colors[2]
