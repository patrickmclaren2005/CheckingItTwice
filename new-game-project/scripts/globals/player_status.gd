extends Node

var new_score:int = 0
var high_score:int = 0
var achieved_new_score:bool = false

func reset():
	new_score = 0
	achieved_new_score = false

func add_to_score():
	new_score += 1
	if new_score > high_score:
		achieved_new_score = true
		high_score = new_score
