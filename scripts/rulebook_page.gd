class_name RulebookPage
extends Node2D

const rule_scene = preload("res://scenes/rule.tscn")

@export var container:Container
@export var rules:Array[ToyRule] = []

func _ready() -> void:
	if container == null:
		push_warning("ERROR: Page container not configured.")
		container = $ColorRect/outline/padding/container
	if rules == null:
		push_error("ERROR: Rules not configured.")
	
	write_rules()

func write_rules():
	var header:RichTextLabel = rule_scene.instantiate()
	header.text = "Rules\n-----\n"
	container.add_child(header)
	for rule in rules:
		var rule_text = rule.description
		var rule_label:RichTextLabel = rule_scene.instantiate()
		rule_label.text = rule_text
		container.add_child(rule_label)
