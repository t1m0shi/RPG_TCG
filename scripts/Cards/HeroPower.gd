class_name HeroPower
extends Node

@export var hero_power_data:HeroPowerData
@export var use_animaton:AnimatedSprite2D #or some kind of animation, i'll get into those weeds later
@export var player:Player

@export var is_available:bool = true #resets each turn if active

func _ready():
	player = get_parent()

#TODO actually implement passive hero powers. this doesn't actually allow passive ones to get used since there's nowhere it gets triggered
func use_power(player_mana:ManaComponent, _target:TargetComponent=null): #called by the player class?
	var cost = hero_power_data.get_cost()
	if _target and cost <= player_mana.curr_mana and is_available:
		player_mana.lose_mana(cost)
		hero_power_data.effect.apply_effect({"target":_target})
		#TODO maybe fix/add more availability for effects like add amount to the effect event data?
		#TODO add animation here
		Signals.hero_power_used.emit({"source":player, "target":_target})
		if hero_power_data.power_type == hero_power_data.HeroPowerType.ACTIVE:
			is_available = false
		#match power_type: #could probly just be if, but in case there's more types later idk
			#HeroPowerType.ACTIVE:
				#is_available = false
			#_:
				#pass


func _on_turn_start():
	is_available = true
