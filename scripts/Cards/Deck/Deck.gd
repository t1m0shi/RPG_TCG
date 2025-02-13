##Hopefully represents more of the physical deck in game
class_name Deck
extends Node

@export var cards_holder:Node ##node that holds all the physical cards
@export var cards_in_deck:Array[Node] #this might also just be a collection of the card children.
@export var decklist:DeckList
@export var deck_type:DeckType
@export var all_cards:ResourceGroup #maybe this only loads during deck creation? well maybe it's a good idea to load all the cards_in_deck during a battle that way there's no issues mid-match. or maybe just load all cards_in_deck on startup so it's in memory #TODO optimize card loading
var loaded_card_data:Array[CardData]

enum DeckType {UNIT, SKILL}

func _ready():
	load_deck()
	generate_deck()
#	cards_holder = find_children("*", "deckholder")[0]
	#cards_in_deck.assign(cards_holder.get_children())
	cards_in_deck = cards_holder.get_children()
	
func load_deck():
	#for file in DirAccess.get_files_at("res://cards_in_deck/resources/card_datas/"):
		#var res_file = "res://cards_in_deck/resources/card_datas/" + file
		#var card:Card_Data = load(res_file) as Card_Data
	all_cards.load_all_into(loaded_card_data) #TODO optimize here?, might just do all in the initial screen, then during battle you already have them loaded maybe
	
##Creates the physical deck with nodes
func  generate_deck(_decklist:DeckList=self.decklist):
	for card in decklist.cards:
		for copies in decklist.cards[card]:
			#create a new card with the pre-made card data for the corresponding card
			var c = decklist.generate_card(card)
			add_card(c)
	shuffle()

#draw a card. Implement multiple draws and adding to hand in different script
func draw_card() -> Node:
	return cards_in_deck.pop_back()

func shuffle():
	randomize()
	cards_in_deck.shuffle()
	
#for putting a card back in (also need to shuffle after probably)
func add_card(card:Card):
	cards_in_deck.push_back(card)
	
func remove_card():
	push_error("removing cards_in_deck from the deck not implemented yet")

func insert_card_at(card:Card, index:int):
	cards_in_deck.insert(index,card)

func lookat_card(index:int):
	return cards_in_deck[index]
	
func get_random() -> Card:
	return cards_in_deck.pick_random()
	
func is_empty() -> bool:
	return cards_in_deck.is_empty()
	
func search_for(name:String) -> Array[Card]:
	var searched = []
	searched = cards_in_deck.filter(func(c:Card):
		return c.card_data.name == name)
	return searched

##Modifies each card in the deck ie decrease the cost by 1. Callable must check for the type of card just in case it does not have a mana cost etc
func modify_cards(x:Callable):
	cards_in_deck.map(x)

func decksize() -> int:
	return cards_in_deck.size()
