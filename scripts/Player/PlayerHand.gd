#Represents the player's hand
class_name PlayerHand
extends HBoxContainer

#@onready var card_holder:HBoxContainer #= %CardHolder
#@export var cardsInHand: Array[Card] #basically will just be the children

#func draw_card(card:Card):
	#self.add_child(card)
	
func discard_card(card:Card):
	#move it from hand to the graveyard
	#find the card in hand, or choose it?
	push_error("discard Not implemented yet")
	Signals.card_discarded.emit({"card":card})
	Signals.cards_in_hand_change.emit()
	
func discard_random_card():
	if get_handSize() == 0 : return
	var discard = get_cardsInHand().pick_random()
	discard_card(discard)

func get_cardsInHand():
	return self.get_children()
	
func get_handSize():
	return self.get_child_count()
