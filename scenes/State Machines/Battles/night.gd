##Cleanup step where Players and their armies go to sleep, losing temporary buffs, discarding to hand size, etc.
extends TurnPhaseState

func begin_phase():
	#wait for reset temp stats and whatnot, like shield
	#wait for player discards to handsize
	end_phase()

func end_phase():
	next_state = DAWN
	super()
