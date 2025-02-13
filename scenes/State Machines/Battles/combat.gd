##Players actions are limited during this phase
extends TurnPhaseState

func begin_phase():
	pass
	
func _process(delta):
	pass
	#do actions
	
func end_phase():
	next_state = AFTERNOON
	super()
