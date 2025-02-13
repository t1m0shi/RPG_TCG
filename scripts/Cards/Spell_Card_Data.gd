class_name SpellCardData
extends CardData

@export_category("Base Stats")
#@export var name:String = "placeholder name"
#@export var cost: int = 0
#@export var art: Sprite2D
@export var spell_speed:Util.SPELL_SPEED

@export_category("Stat Modifiers")
#@export var cost_mod:int = 0
#@export var type_mods:Array[Util.TYPES] = []
#@export var keyword_mods:Array[Keyword] = []
@export var spell_speed_mod:Util.SPELL_SPEED #will replace the speed eg. all your slow spells are now fast
#@export var ability_mods:Array[Ability] = [] #can maybe add abilities to cards

#@export_category("Card Metadata")
#@export var rarity:Rarity
#enum Rarity {Common, Uncommon, Rare, Epic, Legendary}
#@export var expansion:String #maybe will make an enum or some kind of class or grouping classification to implement expansions in the future

#var card:Card
#var card_type#:Variant.Type #if it's a permanent or spell?

func _ready():
	super()
	spell_speed_mod = spell_speed

## allows the card to be aware of the relevant triggers
func update_triggers():
	super()
	
func get_spell_speed():
	return spell_speed_mod
