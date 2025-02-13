##An effect that when triggered, deals an amount of damage
class_name DamageEffect
extends Effect

#var source
@export var amount:int
#@export var damage_component:DamageComponent

#func _ready():
func _init(damage:int):
	#effect_type = Util.EFFECT_TYPE.Damage
	amount = damage

func apply_effect(event_data):
	target.get_target().health.take_damage(event_data["source"], event_data["amount"])
