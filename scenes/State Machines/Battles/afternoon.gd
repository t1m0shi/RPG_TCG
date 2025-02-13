##Basically the same as Morning, except if they Engage again, it will return to Afternoon state
extends TurnPhaseState


var passes = 0 #when passes = # of players, go to dinner

func begin_phase():
	pass
	#do actions? idk what to do here

func _update(delta):
	#if passes == players.size():
		#next_state = DINNER
		#end_phase()
	#engage()
	pass
	#maybe handle actions here?
	
func engage():
	#if player had initiative, move to combat phase
	next_state = COMBAT
	end_phase()

func end_phase():
	super()
