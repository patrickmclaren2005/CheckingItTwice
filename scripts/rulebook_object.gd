class_name RulebookObject
extends Node2D

@export var rulebook_page:PackedScene
@export var rulebook_cover:PackedScene
@export var rulebook_back:PackedScene
@export var rulebook:Rulebook

@export var left_side:Area2D
@export var right_side:Area2D

var pages:Array[Node2D] = []
@export var current_page:Node2D
var current_page_index:int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	left_side.input_event.connect(left_side_click)
	right_side.input_event.connect(right_side_click)
	create_rulebook()

func create_rulebook():
	pages.clear()
	var cover:RulebookCover = rulebook_cover.instantiate()
	add_page(cover)
	
	var top_page:RulebookPage = rulebook_page.instantiate()
	top_page.rules = rulebook.top_rules
	add_page(top_page)
	
	var robot_page:RulebookPage = rulebook_page.instantiate()
	robot_page.rules = rulebook.robot_rules
	add_page(robot_page)
	
	var jack_page:RulebookPage = rulebook_page.instantiate()
	jack_page.rules = rulebook.jack_rules
	add_page(jack_page)
	
	var doll_page:RulebookPage = rulebook_page.instantiate()
	doll_page.rules = rulebook.doll_rules
	add_page(doll_page)
	
	var back:RulebookCover = rulebook_back.instantiate()
	add_page(back)
	
	for page in pages:
		if page != current_page:
			page.visible = false
	
	show_page(current_page_index)

func left_side_click(_viewport, event:InputEvent, _shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed == false:
			current_page_index = clampi(current_page_index - 1, 0, pages.size()-1)
			show_page(current_page_index)
func right_side_click(_viewport, event:InputEvent, _shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed == false:
			current_page_index = clampi(current_page_index + 1, 0, pages.size()-1)
			show_page(current_page_index)

func add_page(page:Node2D):
	add_child(page)
	pages.append(page)

func show_page(index:int):
	for page in pages:
		page.visible = false
	
	pages[index].visible = true
