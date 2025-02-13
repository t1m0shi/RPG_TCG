##An effect that when triggered, applies a heal for an amount
class_name HealEffect
extends Effect

#var source
@export var amount:int
#@export var required_vars = ["source", "amount"]
#@override var effect_type = Util.EFFECT_TYPE.Heal

#func _ready():
func _init(heal:int):
	#effect_type = Util.EFFECT_TYPE.Heal
	amount = heal

func apply_effect(event_data):
	#parse_event_data(event_data)
	target.get_target().health.heal(event_data["source"], event_data["amount"])

#func parse_event_data(event_data):
	#for v in required_vars:
		#
