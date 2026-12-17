class_name Shadow
extends Node2D

@export var root_sprite:Node2D
@export var shadow_sprite:Sprite2D
@export var offset:float = 5.0

func _ready() -> void:
	if root_sprite is Sprite2D:
		shadow_sprite.texture = root_sprite.texture
	shadow_sprite.z_index = -1
	shadow_sprite.position.y = offset
	hide_shadow()

func show_shadow():
	shadow_sprite.visible = true

func hide_shadow():
	shadow_sprite.visible = false
