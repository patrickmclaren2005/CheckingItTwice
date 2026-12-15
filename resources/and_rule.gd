class_name AndRule
extends ToyRule

@export var ruleList:Array[ToyRule]

func check_rule(toy:Toy) -> bool:
	for rule in ruleList:
		if rule.check_rule(toy) == false:
			return false
	
	return true
