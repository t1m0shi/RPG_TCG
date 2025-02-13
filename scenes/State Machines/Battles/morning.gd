##Players can do any amount of actions, and if a player has initiative can Engage in order to move to combat
extends TurnPhaseState

var attacked = false
var passes = 0 #when passes = # of players, go to respite

func begin_phase():
	attacked = false
	#do actions? idk what to do here

func _update(delta):
	#if passes == players.size():
		#gain_respite()
	#engage()
	pass
	#maybe handle actions here?
	
func engage():
	#if player had initiative, move to combat phase
	#transitioning_to.emit(COMBAT)
	attacked = true
	end_phase()

func gain_respite():
	#if both players pass without attacking, we skip combat and afternoon and go to respite phase
	end_phase()

func end_phase():
	if attacked:
		next_state = COMBAT
	else:
		next_state = RESPITE
	super()
