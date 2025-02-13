class_name MoneyComponent
extends Resource

@export var curr_money:int = 0

var parent

func start(par):
	parent = par

func gain_money(amount:int):
	curr_money += amount
	Signals.gain_money.emit(amount)
	
func lose_money(amount:int):
	var lost = min(amount, curr_money)
	curr_money -= lost
	Signals.lose_money.emit(lost)
