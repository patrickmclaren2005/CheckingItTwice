class_name ToyDetector
extends Area2D

signal create_top
signal success
signal failure

@export var good_toys:bool

func generate_new_toy():
	print("creating new toy!!")
	create_top.emit()

func check_entered_toy_status(toy:Toy):
	generate_new_toy()
	if toy.approved == good_toys:
		success.emit()
		return
	
	if good_toys:
		# put bad toy in good toy area
		failure.emit(toy.errors)
	else:
		# put good toy in bad toy area
		var toy_clear_array:Array[String]
		toy_clear_array.append("Toy cleared for packaging.")
		failure.emit(toy_clear_array)
