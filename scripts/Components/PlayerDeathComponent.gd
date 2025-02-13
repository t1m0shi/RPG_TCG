##handles dying for whatever
class_name PlayerDeathComponent
extends Node

var parent

func start(par):
	parent = par

func die():
	#lose the game
	print("you died!")
	#change game_state
	get_tree().quit()
