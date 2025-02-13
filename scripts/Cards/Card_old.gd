class_name Card_old
extends Node

@export var card:Card_Data #what is the card "war chef" + abilities etc
var card_owner:Player
var card_controller:Player
@onready var physical_card = %"Physical Card"
@onready var source:TargetComponent
#@export var abilities:Array[Ability] = []
#var triggers:Array[Util.TRIGGER_CONDITION] = []
#@onready var hand = $"Hand"

#region signals
#signal damage_dealt(source, target, amount) #only some cards use this obv
signal played(player:Player, card:Card)
#endregion

func _ready():
	card.parent = self
	card.card_type = typeof(self)
	#attach_triggers()
	update_labels()


func update_labels():
	physical_card.name_label.text = card.name
	physical_card.cost_label.text = card.cost
	
	for k in range(0, card.keywords.size()):
		if k == 0:
			physical_card.abilities_label.text += card.keywords[k].word
		elif k == card.keywords.size()-1:
			physical_card.abilities_label.text += ", " + card.keywords[k].word + "\n"
		else:
			physical_card.abilities_label.text += ", " + card.keywords[k].word
	for e in range(0, card.effects.size()):
		if e == 0:
			physical_card.abilities_label.text += card.effects[e].description
		#elif e == card.keywords.size()-1:
			#physical_card.abilities_label.text += ", " + card.effects[e].description + "\n"
		else:
			physical_card.abilities_label.text += ", " + card.effects[e].description
	#for n in card.health:
		#physical_card.health_container.add(card.heart)

func _init(_data:Card_Data):
	self.card = _data

func play(): #physically moved card into play zone?
	#do the card's stuff
	played.emit(self)

func _on_played(card):
	push_error("on_play not implemented")

###allows the card to have the correct listeners
#func attach_triggers():
	##push_error("Didn't implement the signal listeners")
	##make sure card has the triggers it cares about
	#card.update_triggers()


#used for activated abilities?
func trigger_ability(ability:Ability):
	for effect in ability:
		effect.execute()

#region comparison
func equal(card1:Card_Data, card2:Card_Data):
	return true if card1.name == card2.name else false

func equal_byname(card1:String, card2:Card_Data):
	return true if card1 == card2.name else false
#endregion
