##Base class that implements the remove() function to remove an effect after a duration or trigger
class_name PersistentEffect
extends Effect

#@export var remove:Callable  = remove_effect

func apply_effect(event_data):
	super(event_data)
	
## Called when the effect expires or is removed, so only on persistent effects
func remove_effect(event_data):
	push_error("remove not implemented yet")

func execute(event_data):
	super(event_data)
	remove_effect(event_data)
