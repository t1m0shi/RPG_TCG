##Base Class that represents any effect happening that an effect would extend. Very generic. 
##For example, one might have a healEffect or damageEffect that does a certain amount, or a drawEffect to draw an amount of cards
class_name Effect
extends Resource

#@export var name:String
#@export var description:String
#@export var effect_type:Util.EFFECT_TYPE
#@export var trigger:Util.TRIGGER_CONDITION
#@export var apply:Callable  = apply_effect
#@export var required_var:Dictionary
var target:TargetComponent

## Called when the effect is triggered
#func apply_effect(_source, _target:TargetComponent):
func apply_effect(signal_data:Dictionary):
	push_error("has no effect implmented")

func execute(signal_data:Dictionary):
	apply_effect(signal_data)
