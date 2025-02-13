class_name ExperienceComponent
extends Resource

@export var curr_exp:int = 0
@export var exp_to_level:int = 10
@export var level:int = 1
@export var level_scaling:int = 2 #exp needed increases by this much * previous level: 10 @ lvl 1, 15 @ lvl 2, 20 @ level 3 etc. might decrease.
var parent

func start(par):
	parent = par

func gain_exp(amount:int):
	Signals.gain_exp.emit(amount) #maybe only call this at the source so it triggers only once?
	var exp_needed = exp_to_level - curr_exp
	if amount < exp_needed:
		curr_exp += amount
		return
	else:
		level_up()
		curr_exp = 0
		amount -= exp_needed
		gain_exp(amount)

func level_up():
	exp_to_level += level * level_scaling
	level += 1
	Signals.level_up.emit(parent)
