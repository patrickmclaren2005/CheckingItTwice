class_name ToyRule
extends Resource

@export var characteristic:String
@export var value:Variant
@export var expected_result:bool
@export var array_index:int = -1
@export var description:String
@export var failure_message:String

func check_rule(toy:Toy) -> bool:
	if not toy.specifications.has(characteristic):
		push_warning("Toy is missing: " + characteristic)
		return false
	
	var target:Variant = toy.specifications[characteristic]
	
	if array_index >= 0:
		if not target is Array or array_index >= target.size():
			return false
		
		target = target[array_index]
	print("Characteristic: ", characteristic)
	print("Target: ", target)
	print("Target type: ", type_string(typeof(target)))
	print("Value: ", value)
	print("Value type: ", type_string(typeof(value)))
	
	var result = target == value
	return result == expected_result
