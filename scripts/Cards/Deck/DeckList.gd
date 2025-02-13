##Hopefully represents more of the in-between data that can be used while deckbuilding and starting the game
class_name DeckList
extends Node

@export var deck_name:String
@export var cards:Dictionary[CardData, int] #which card, how many copies
@export var max_cards:int = 30
@export var max_copies:int = 3
#@export var skills:Array[Skill]


@export var deck_type:DeckType
enum DeckType {UNIT, SKILL}
@export var player_class:PlayerClassData




##uses find_key to find the card and returns the card_data if it contains it, otherwise null so need to handle null case if finding a card in the list
func find_card(card:CardData) -> CardData:
	return cards.find_key(card)

func _get_size() -> int:
	var total = 0
	for entry in cards.values():
		total += entry
	return total

func add_card(card:CardData): #check for maximum allowed during deck creation, this is more generic
	if cards.has(card):
		cards[card] += 1
	else:
		cards[card] = 1

func remove_card(card:CardData):
	if cards.has(card):
		cards[card] -= 1
	else:
		cards.erase(card)
