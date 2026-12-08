class_name OrRule
extends ToyRule

@export var ruleList:Array[ToyRule]

func check_rule(toy:Toy) -> bool:
	for rule in ruleList:
		if rule.check_rule(toy):
			return true
	
	return false
