class_name ToyDetector
extends Area2D

signal create_top

@export var good_toys:bool

func generate_new_toy():
	print("creating new toy!!")
	create_top.emit()
