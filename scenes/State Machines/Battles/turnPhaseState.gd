class_name TurnPhaseState extends State

#Phases in the turn
const MORNING = "Morning"
const BREAKFAST = "Breakfast"
const DAWN = "Dawn"
const COMBAT = "Combat"
const AFTERNOON = "Afternoon"
const RESPITE = "Respite"
const DINNER = "Dinner"
const NIGHT = "Night"

#var next_state

func _start():
	super()
	begin_phase()
	#await end_phase()
	#_exit()
	#
#func _exit():
	#next_state = 
	#super()

func begin_phase():
	push_error("start of phase nyi")
	
func end_phase():
	push_error("end of phase nyi, assign next_state")
	_exit()
