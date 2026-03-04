class_name SnackPhysics
extends RigidBody2D

signal clicked
var held = false
var onSlot = false
var slotRef : Area2D

func _physics_process(delta: float) -> void:
	if held:
		global_transform.origin = get_global_mouse_position()

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			clicked.emit(self)

func pickup():
	if held:
		return
	freeze = true
	held = true
	
func drop(impulse = Vector2.ZERO):
	if held:
		freeze = false
		apply_central_impulse(impulse)
		held = false
		
func entered_to_slot(slotEntered : Area2D, startingPos : Vector2):
	slotRef = slotEntered
	held = false
	onSlot = true
	freeze = true
	rotation = 0
	global_transform.origin = startingPos

func exited_to_slot():
	slotRef = null
	onSlot = false
	freeze = false
