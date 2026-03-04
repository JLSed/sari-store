extends Node2D

@onready var lumpia = preload("res://components/snacks/lumpia.tscn")
@onready var clover = preload("res://components/snacks/clover.tscn")

var held_object = false

func _on_pickable_clicked(object):
	if !held_object:
		object.pickup()
		held_object = object

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if held_object and !event.pressed:
			held_object.drop()
			held_object = null

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/starting_menu.tscn")

func _on_button_2_pressed() -> void:
	var new = lumpia.instantiate()
	new.clicked.connect(_on_pickable_clicked)
	add_child(new)
	

func _on_button_3_pressed() -> void:
	var new = clover.instantiate()
	new.clicked.connect(_on_pickable_clicked)
	add_child(new)
	
