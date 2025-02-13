##Players and their units didn't have to go to combat this turn, so at the end of the turn before dinner players can get benefits, and essentially replaces Afternoon with this passive step.
extends TurnPhaseState

func begin_phase():
	#trigger the effects
	#wait for stack/animations to complete
	end_phase()

func end_phase():
	next_state = DINNER
	super()
