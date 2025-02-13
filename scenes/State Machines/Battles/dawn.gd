##Players wake up, causing their units and mana to refresh (untap), and draw card for turn (or reinforce?)
extends TurnPhaseState

func begin_phase():
	#untap all permanents
	#refresh hero power
	#untap all mana
	#draw for turn
	push_error("nyi")
	end_phase()

func end_phase():
	next_state = BREAKFAST
	super()
