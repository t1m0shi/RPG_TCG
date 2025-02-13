class_name CardData
extends Resource

@export_category("Base Stats")
@export var name:String = "placeholder name"
@export var cost: int = 0
#@export var art: Sprite2D
@export var abilities: Array[Ability] =[]
@export var types: Array[Util.TYPES] = [] #basically just tags some effects might use
@export var keywords:Array[Keyword] = []

@export_group("Stat Modifiers")
@export var cost_mod:int = 0
@export var type_mods:Array[Util.TYPES] = []
@export var keyword_mods:Array[Keyword] = []
@export var ability_mods:Array[Ability] = [] #can maybe add abilities to cards

@export_category("Card Metadata")
@export var rarity:Rarity
enum Rarity {Common, Uncommon, Rare, Epic, Legendary}
@export var expansion:String #maybe will make an enum or some kind of class or grouping classification to implement expansions in the future

#var card:Card
var parent
var card_type#:Variant.Type #if it's a permanent or spell?
#var triggerlist:Array[Util.TRIGGER_CONDITION]

func start():
	update_triggers()

## allows the card to be aware of the relevant triggers
func update_triggers():
	for ability in abilities:
		#ex: ability 1 is lifeteal, so trigger would be "on_damage", and the method would be the trigger ability which would trigger each effect (heal=damage dealt)
		#ability 2 is deal 1 damage when i attack, so the trigger would be "on_attack", which would call an ability that has deal 1 damage effect
		ability.connect(ability.trigger, ability._on_trigger_ability)
	for keyword in keywords:
		keyword.connect(keyword.trigger, keyword._on_trigger_ability)
