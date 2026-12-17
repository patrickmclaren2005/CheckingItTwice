class_name Draggable
extends Area2D

signal destroyed_rulebook

@export var root:Node2D
@export var shadow:Shadow
@export var drag_enabled:bool = true

var mouse_detected:bool = false
var distance_from_mouse:Vector2
var is_being_dragged:bool = false
var start_in_drag:bool = false

var current_area:Area2D

func _ready() -> void:
	print("Shadow exported reference: ", shadow)
	print("Shadow node path: ", get_path())

	if root == null:
		push_warning("Warning: Root of draggable is null. Assigning...")
		root = get_parent()

	if shadow == null:
		print("Shadow is null, attempting node lookup...")
		shadow = $shadow

	print("Shadow after assignment: ", shadow)

func _physics_process(_delta: float) -> void:
	var view_rect:Rect2 = get_viewport_rect()
	var vec_rect:Vector2 = view_rect.size
	
	root.global_position = clamp(root.global_position, Vector2.ZERO, vec_rect)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("select"):
		if mouse_detected:
			distance_from_mouse = root.position - get_global_mouse_position()
			if shadow:
				shadow.show_shadow()
		start_in_drag = mouse_detected
	if Input.is_action_pressed("select") and start_in_drag:
		if mouse_detected and root:
			root.position = get_global_mouse_position() + distance_from_mouse
			is_being_dragged = true
	if Input.is_action_just_released("select"):
		if is_being_dragged == true:
			send_toy(current_area)
		is_being_dragged = false
		if shadow:
			shadow.hide_shadow()
func _on_mouse_entered() -> void:
	mouse_detected = true

func _on_mouse_exited() -> void:
	mouse_detected = false

func _on_area_entered(area: Area2D) -> void:
	if area is not ToyDetector:
		return
	if root is not Toy and root is not RulebookObject:
		return
	if Input.is_action_pressed("select") == true:
		current_area = area
		return

func send_toy(toy_area:ToyDetector):
	if toy_area == null:
		return
	var toy = root
	if toy is not Toy:
		if toy is RulebookObject:
			destroyed_rulebook.emit()
			toy.queue_free()
		return
	toy_area.check_entered_toy_status(toy)
	root.queue_free()


func _on_area_exited(area: Area2D) -> void:
	current_area = null
