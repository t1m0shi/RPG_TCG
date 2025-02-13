##Allows someone to draw a card
class_name DrawComponent
extends Node

@export var deck:Deck
@export var hand:PlayerHand
var player:Player

signal draw_card

func start(par):
	player = par
	hand = player.hand
	deck = player.main_deck

func draw_cards(amount:int, _from:Deck=deck, _to:HBoxContainer=hand) -> void:
	#draw x cards from a deck and put it into a hand
	var cards_drawn = 0
	for i in amount:
		var drawn = _from.draw_card() as Card
		if not drawn:
			player.gain_fatigue()
		else:
			drawn.get_parent().remove_child(drawn)
			_to.call_deferred("add_child", drawn)
			drawn.physical_card._on_draw()
			#drawn.connect("draw_card", drawn.physical_card._on_draw({"amount": 1 , "deck":_from, "player":player}))
			#draw_card.emit()
		Signals.card_drawn.emit({"amount": 1 , "deck":_from, "player":player})
		Signals.cards_in_hand_change.emit()
		cards_drawn += 1
	#print("drew %s cards", amount)


func test_draw():
	pass
	
