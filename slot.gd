extends Area2D

var held_object : SnackPhysics
var held_num = 0

func _on_body_entered(body: SnackPhysics) -> void:
	# prevents other object from taking the slot when there is already a held_object
	if !held_object:
		body.entered_to_slot.call_deferred(self, position)
		held_object = body
	else:
		# if the body is the same as held_object, it will stack the body to held_object
		if body.get_script() == held_object.get_script():
			held_num +=1
			# to make sure new object added is always that the back
			get_parent().move_child(body, 0)
			# TODO upgrade this
			var position_offset = 5 * held_num
			body.entered_to_slot.call_deferred(self, Vector2(position.x, position.y + position_offset))
			print(position_offset)


func _on_body_exited(body: SnackPhysics) -> void:
	# releases the held_object only if it is the held_object itself
	if body == held_object:
		body.exited_to_slot.call_deferred()
		held_object = null
