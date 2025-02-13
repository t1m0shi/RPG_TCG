class_name UnitCard
extends PermanentCard

#@export var health:HealthComponent
#@export var attack:AttackComponent
#@export var data:UnitCardData

signal unit_attacked(source:UnitCard, target:TargetComponent) #can attack a player or unit, so have to target the component
signal unit_death(source:UnitCard)

func _ready():
	super()
	#card = data
	card.health.parent = self
	card.attack.parent = self

func update_labels():
	super()
	push_error("need to implement unit attack stats on the card's label")
	push_error("need to implement unit health stats on the card's label")
	physical_card.update_label(physical_card.type_label, "Unit")

#func go_to_combat(target):
	#unit_attacked.emit(self, target)
	#attack.attack(target)
	
func die():
	#go to graveyard
	#reward exp/gold to opp
	leave_battlefield.emit({"owner": card_owner})
	unit_death.emit(self)
	

#need to connect to a different signal: etb, ondeath etc
#func _activate(_source, _target, _amount):
	#for effect in card_data.effects:
		#effect.apply(card_data, _target, _amount)


#func _on_attacked(source, target):
	#for effect in card_data.effects:
		#if effect.trigger == Util.TRIGGER_CONDITION.ONATTACK:
			#effect.apply(source, target)
#
#
#func _on_damage_dealt(source, target, amount):
	#pass # Replace with function body.
