##Used to generate cards and decks
class_name CardFactory
extends Node

@export var unit_card_template:PackedScene
@export var spell_card_template:PackedScene
@export var skill_card_template:PackedScene
@export var card_templates:ResourceGroup
var loaded_templates:Array[PackedScene]

func _ready():
	load_templates()

func load_templates():
	card_templates.load_all_into(loaded_templates)
	#for template in loaded_templates:
		#

##To be used by the Deck at the beginning of battle to instantiate the physical deck and assign the card data
func generate_card(data:Card_Data) -> PackedScene:
	var new_card
	match data.card_type:
		UnitCard:
			#new_card = unit_card_template.instantiate()
			var u = func is_unit(data:Card_Data): return data.card_type is UnitCard #might need to change
			new_card = loaded_templates[loaded_templates.find_custom(u.bind(data))]
		SpellCard:
			var s = func is_spell(data:Card_Data): return data.card_type is SpellCard #might need to change
			new_card = loaded_templates[loaded_templates.find_custom(s.bind(data))]
		#Skill:
			#skill_card_template.instantiate()
		_:
			push_error("no card template found")
	return new_card
