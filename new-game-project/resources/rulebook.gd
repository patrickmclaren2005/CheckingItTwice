class_name Rulebook
extends Resource

enum RulebookCategories {
	SPINNING_TOP,
	DOLL,
	ROBOT,
	JACKINTHEBOX
}

@export_category("Spinning Top Rules")
@export var top_rules:Array[ToyRule] = []

func check_rules(category:RulebookCategories, toy:Toy) -> bool:
	var success = true
	if category == RulebookCategories.SPINNING_TOP:
		for rule in top_rules:
			if rule.check_rule(toy) == false:
				success = false
				toy.errors.append(rule.failure_message)
	
	return success
