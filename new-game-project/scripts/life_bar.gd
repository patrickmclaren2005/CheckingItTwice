class_name LifeBar
extends Node2D

signal zero_life

@export var container:HBoxContainer
@export var life_img:PackedScene

@export var life_max:int = 5

var current_life = life_max

func _ready():
	for life in life_max:
		var life_node = life_img.instantiate()
		container.add_child(life_node)
	
func add_life():
	if current_life >= life_max:
		return
	
	var life_node = life_img.instantiate()
	container.add_child(life_node)
	current_life += 1

func remove_life():
	var life_node = container.get_child(container.get_child_count() - 1)
	container.remove_child(life_node)
	current_life -=1
	if current_life <= 0:
		zero_life.emit()
