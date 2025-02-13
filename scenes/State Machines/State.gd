class_name State extends Node

signal transitioning_to(next:State)
signal transitioned_to(me:State)

@export var next_state:String

func _start():
	transitioned_to.emit(self.name)
	
func _update(delta):
	pass

func _physics_update(delta):
	pass

func _exit():
	if next_state == null:
		push_error("Must assign a state to transition to.")
	else:
		transitioning_to.emit(next_state)
