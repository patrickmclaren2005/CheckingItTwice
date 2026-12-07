class_name Draggable
extends Area2D

@export var root:Node2D
@export var drag_enabled:bool = true

var mouse_detected:bool = false
var distance_from_mouse:Vector2
var is_being_dragged:bool = false
var start_in_drag:bool = false

var current_area:Area2D

func _physics_process(delta: float) -> void:
	var view_rect:Rect2 = get_viewport_rect()
	var vec_rect:Vector2 = view_rect.size
	
	root.global_position.x = clampf(root.global_position.x, 0, vec_rect.x)
	root.global_position.y = clampf(root.global_position.y, 0, vec_rect.y)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("select"):
		if mouse_detected:
			distance_from_mouse = root.position - get_global_mouse_position()
		start_in_drag = mouse_detected
	if Input.is_action_pressed("select") and start_in_drag:
		if mouse_detected and root:
			root.position = get_global_mouse_position() + distance_from_mouse
			is_being_dragged = true
	if Input.is_action_just_released("select"):
		if is_being_dragged == true:
			send_toy(current_area)
		is_being_dragged = false
func _on_mouse_entered() -> void:
	mouse_detected = true

func _on_mouse_exited() -> void:
	mouse_detected = false

func _on_area_entered(area: Area2D) -> void:
	if area is not ToyDetector:
		return
	if root is not Toy:
		return
	if Input.is_action_pressed("select") == true:
		current_area = area
		return

func send_toy(toy_area:ToyDetector):
	if toy_area == null:
		return
	var toy = root
	if toy is not Toy:
		return
	toy_area.check_entered_toy_status(toy)
	root.queue_free()


func _on_area_exited(area: Area2D) -> void:
	current_area = null
