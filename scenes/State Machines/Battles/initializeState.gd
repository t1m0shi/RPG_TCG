class_name InitialState
extends State

@export var on_initialize_complete_load:State

func _start():
	push_error("NYI")
	#do initialization you need to do: loading files etc
	#transition to first scene on completion
	_exit()

func _exit():
	next_state = on_initialize_complete_load.name
	super()
	#transitioning_to.emit(on_initialize_complete_load.name)
