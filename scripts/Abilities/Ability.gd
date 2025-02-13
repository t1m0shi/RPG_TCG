##A Card may have many abilities. An ability will be made up of effects. So the all of the ability's effects will trigger on the correct signal.
class_name Ability
extends Resource

@export var description:String
#@export var trigger:Util.TRIGGER_CONDITION 
#@export var effects:Dictionary[Effect, Util.TRIGGER_CONDITION]#"effect_index": trigger
@export var effects:Array[Effect] #1 or many effects
#@export var trigger:Util.TRIGGER_CONDITION #maybe just make this a signal directly?
@export var trigger:String#Signal = Signals.damage_dealt
@export var source:CardData


#func attach_triggers():
	#for e in effects:
		#
	
func _on_ability_trigger():
	TheStack.put_on_stack(self) #TODO tie it back to the source better?
	

func resolve_ability(event_data):
	for effect in effects:
		effect.execute(event_data)
