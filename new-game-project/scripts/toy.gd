class_name Toy
extends Node2D

var approved:bool
var specifications: Dictionary[String, Variant]

func add_value_to_spec(name:String, value:Variant):
	specifications[name] = value
