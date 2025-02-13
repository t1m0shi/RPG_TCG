class_name StateMachine
extends Node

@export var initial_state:InitialState
@export var curr_state:State
var prev_state:State
#var next_state:State
#enum PossibleStates {}

func _ready():
	for state in get_children():
		state.transitioning_to.connect(_transition_state_by_name)
		
	_initialize()

func _process(delta):
	curr_state._update(delta)

func _physics_process(delta):
	curr_state._physics_update(delta)

func _transition_state(to:State):
	prev_state = curr_state
	curr_state = to
	if curr_state == null:
		push_error(owner.name + ": Trying to transition but it does not exist.")
		return
	#if prev_state != null: await prev_state._exit()
	curr_state._start()
	
func _transition_state_by_name(to:String):
	_transition_state(find_child(to))

func _initialize():
	curr_state = initial_state
	initial_state._start()
