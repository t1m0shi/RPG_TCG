class_name DeckCreator
extends Node

#the mode where a player is able to modify the cards in a decklist
var decklist:DeckList
var decksize:int = 0
#const max_cards:int = 30 #moved this to the decklist itself so it can have its own rules: unit deck vs skill deck
#const max_copies:int = 3
var deck_indicator:Label #ex shows x/40 cards you currently have added

signal card_added(card:Card_Data)
signal card_removed(card:Card_Data)

func get_deck_size():
	return decklist._get_size()

func add_card(card:Card):
	var name = card.card_data.name
	if decksize < decklist.max_cards:
		if decklist.cards.get(name, 0) < decklist.max_copies: #counts how many copies are already in the decklist, if null/not in deck, returns 0
			#might need to add if 0, = 1? #TODO see if this works, or if i need to add a case where it's 0
			decklist[name] += 1
			decksize += 1
			card_added.emit(card)
		else:
			push_error("Already at %s copies of that card!" % decklist.max_copies) # shouldn't even be possible since I won't have more than 3 copies in any player's collection, so maybe just have logic to grey out/disable the decklist collection button for the card
	else:
		push_error("Deck is full!") #display warning to the player and change the indicator

func remove_card(card:Card):
	var name = card.card_data.name
	if decklist.cards.get(name, 0) > 0:
		decklist[name] -= 1
		decksize -= 1
		card_removed.emit(card)
	else:
		push_error("No more copies!")
