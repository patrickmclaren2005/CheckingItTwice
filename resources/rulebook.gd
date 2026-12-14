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

@export_category("Robot Rules")
@export var robot_rules:Array[ToyRule] = []

@export_category("Jack Rules")
@export var jack_rules:Array[ToyRule] = []

@export_category("Doll Rules")
@export var doll_rules:Array[ToyRule] = []

func check_rules(category:RulebookCategories, toy:Toy) -> bool:
	var success = true
	var ruleset = null
	if category == RulebookCategories.SPINNING_TOP:
		ruleset = top_rules
	elif category == RulebookCategories.ROBOT:
		ruleset = robot_rules
	elif category == RulebookCategories.JACKINTHEBOX:
		ruleset = jack_rules
	elif category == RulebookCategories.DOLL:
		ruleset = doll_rules
	
	if ruleset == null:
		push_error("Error: Ruleset is null")
		return false
	
	for rule in ruleset:
		if rule.check_rule(toy) == false:
			success = false
			toy.errors.append(rule.failure_message)
	
	return success

func get_rules_as_string() -> String:
	var rule_string:String = ""
	rule_string += "Spinning Top Rules:\n"
	for rule in top_rules:
		rule_string += " - " + rule.description + "\n"
	
	rule_string += "\nRobot Rules:\n"
	for rule in robot_rules:
		rule_string += " - " + rule.description + "\n"
	
	return rule_string
