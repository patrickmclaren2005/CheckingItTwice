class_name Shadow
extends Node2D

@export var root_sprite:Sprite2D
@export var shadow_sprite:Sprite2D
@export var offset:float = 10.0

func _ready() -> void:
	shadow_sprite.texture = root_sprite.texture

func show_shadow():
	root_sprite.position.y = root_sprite.position.y - offset

func hide_shadow():
	root_sprite.position.y = root_sprite.position.y + offset
