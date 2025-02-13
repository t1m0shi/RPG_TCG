class_name Card
extends Node

@export var card:CardData #what is the card "war chef" + abilities etc
var card_owner:Player
var card_controller:Player
@onready var physical_card:PhysicalCard = %"Physical Card" #represents the labels, the texture, and physics and GUI input
@onready var source:TargetComponent
#@export var abilities:Array[Ability] = []
#var triggers:Array[Util.TRIGGER_CONDITION] = []
#@onready var hand = $"Hand"

#region signals
#signal damage_dealt(source, target, amount) #only some cards use this obv
#signal card_played(player:Player, card:Card)
#endregion

func _ready():
	card.parent = self
	card.card_type = typeof(self)
	card.start()
	physical_card.attachedto = self
	#attach_triggers()
	update_labels()


func update_labels():
	physical_card.update_label(physical_card.name_label, card.name)
	physical_card.update_label(physical_card.cost_label, str(card.cost))
	for k in range(0, card.keywords.size()):
		if k == 0:
			physical_card.abilities_label.text += card.keywords[k].word
		elif k == card.keywords.size()-1:
			physical_card.abilities_label.text += ", " + card.keywords[k].word + "\n"
		else:
			physical_card.abilities_label.text += ", " + card.keywords[k].word
	for e in range(0, card.abilities.size()):
		if e == 0:
			physical_card.abilities_label.text += card.abilities[e].description
		#elif e == card.keywords.size()-1:
			#physical_card.abilities_label.text += ", " + card.abilities[e].description + "\n"
		else:
			physical_card.abilities_label.text += ", " + card.abilities[e].description
	##for n in card.health:
		##physical_card.health_container.add(card.heart)

#func _init(_data:CardData):
	#self.card = _data

func play(): #physically moved card into play zone?
	Signals.card_played.emit({"player":owner, "card":card})
	#do the card's stuff
	#hopefully triggers get activated lul

#func _on_play():
	#pass

#region comparison
func equal(card1:CardData, card2:CardData):
	return true if card1.name == card2.name else false

func equal_byname(card1:String, card2:CardData):
	return true if card1 == card2.name else false
#endregion
