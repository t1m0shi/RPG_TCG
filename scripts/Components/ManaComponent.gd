class_name ManaComponent
extends Resource

@export_category("Mana")
@export var curr_mana:int
@export var max_mana:int = 0
var parent

func start(par):
	curr_mana = max_mana
	parent = par

func gain_mana(amount:int) -> int:
	var missing_mana = max_mana - curr_mana
	var gained = min(amount, missing_mana)
	curr_mana += gained
	if gained > 0:
		Signals.gain_mana.emit({"amount":gained})
	return gained

func lose_mana(amount:int):
	var lost = min(amount, curr_mana)
	curr_mana -= lost
	if lost > 0:
		Signals.lose_mana.emit({"amount":lost})
