##Players eat breakfast and get triggers on breakfast time
extends TurnPhaseState

func begin_phase():
	#maybe play some animations or w/e
	#wait for the stack of triggers to move on?
	push_error("nyi")
	end_phase()
	
func end_phase():
	next_state = MORNING
	super()
