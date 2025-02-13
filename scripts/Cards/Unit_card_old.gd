class_name UnitCard_old
extends PermanentCard

@export var health:HealthComponent
@export var attack:AttackComponent

signal unit_attacked(source:UnitCard, target:TargetComponent) #can attack a player or unit, so have to target the component
signal unit_death(source:UnitCard)

func _ready():
	super()
	
	physical_card.attack_label.text - card_data.attack
	physical_card.types_label.text = card_data.types
	#for n in card_data.health:
		#add heart pieces to the heart container based on hp
		
	#health = HealthComponent.new()
	#add_child(health)
	#attack = AttackComponent.new()
	#add_child(attack)


func go_to_combat(target):
	unit_attacked.emit(self, target)
	attack.attack(target)
	
func die():
	#go to graveyard
	#reward exp/gold to opp
	leave_battlefield.emit(self)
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
