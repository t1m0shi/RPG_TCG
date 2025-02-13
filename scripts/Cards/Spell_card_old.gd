class_name SpellCard_old
extends Card

@export var target:TargetComponent

#signal casted()
#signal resolved()

func _ready():
	super()
	physical_card.abilities_label.text = card_data.abilities
	physical_card.speed_label.text = card_data.spell_speed

func _on_casted():
	push_error("on_cast not implemented")

func _on_resolved():
	#_activate()
	push_error("on_resolve not implemented")

func resolve(_source, _target, _amount):
	for effect in card_data.effects:
		effect.apply_effect(card_data, _target, _amount)
