class_name ConditionRule
extends ToyRule

@export var condition:ToyRule
@export var requirement:ToyRule

func check_rule(toy:Toy) -> bool:
	if condition.check_rule(toy):
		return requirement.check_rule(toy)
	return true
