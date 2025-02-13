class_name SpellCard
extends Card

@export var target:TargetComponent

signal spell_cast
signal spell_resolved

func _ready():
	super()
	#connect("card_played", _on_play)

func update_labels():
	super()
	physical_card.update_label(physical_card.speed_label, card.get_spell_speed())
	physical_card.update_label(physical_card.type_label, "Spell")

func play():
	super()
	spell_cast.emit({"player":owner, "card":card})
	#StackManager.put_on_stack()
