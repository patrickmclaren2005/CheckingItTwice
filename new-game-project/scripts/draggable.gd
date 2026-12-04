class_name Draggable
extends Area2D

@export var root:Node2D
@export var drag_enabled:bool = true

var mouse_detected:bool = false
var distance_from_mouse:Vector2

func _physics_process(delta: float) -> void:
	var view_rect:Rect2 = get_viewport_rect()
	var vec_rect:Vector2 = view_rect.size
	
	root.global_position.x = clampf(root.global_position.x, 0, vec_rect.x)
	root.global_position.y = clampf(root.global_position.y, 0, vec_rect.y)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("select") and mouse_detected:
		distance_from_mouse = root.position - get_global_mouse_position()
	if Input.is_action_pressed("select"):
		if mouse_detected and root:
			root.position = get_global_mouse_position() + distance_from_mouse

func _on_mouse_entered() -> void:
	mouse_detected = true

func _on_mouse_exited() -> void:
	mouse_detected = false

func _on_area_entered(area: Area2D) -> void:
	if area is not ToyDetector:
		return
	if root is not Toy:
		return
	var toy_area:ToyDetector = area
	var toy:Toy = root
	var success = toy_area.good_toys == toy.approved
	
	print(toy_area.good_toys)
	print(toy.approved)
	print(success)
	
	toy_area.check_entered_toy_status(toy)
	root.queue_free()
