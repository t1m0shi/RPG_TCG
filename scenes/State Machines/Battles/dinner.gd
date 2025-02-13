##Players eat dinner, and gain additional triggers
extends TurnPhaseState

func begin_phase():
	#trigger stack, wait for stack
	end_phase()

func end_phase():
	next_state = NIGHT
	super()
