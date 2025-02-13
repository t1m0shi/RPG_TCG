class_name UnitCardData
extends PermanentCardData

@export_category("Base Stats")
#@export var name:String = "placeholder name"
#@export var cost: int = 0
@export var attack:AttackComponent #attack component
@export var health:HealthComponent #health component
#@export var abilities: Array[Ability] =[]
#@export var types: Array[Util.TYPES] = [] #basically just tags some effects might use
#@export var keywords:Array[Keyword] = []

@export_group("Stat Modifiers")
#@export var cost_mod:int = 0
@export var atk_mod:int = 0
@export var health_mod:int = 0
#@export var type_mods:Array[Util.TYPES] = []
#@export var keyword_mods:Array[Keyword] = []
#@export var ability_mods:Array[Ability] = [] #can maybe add abilities to cards

#@export_category("Card Metadata")
#@export var rarity:Rarity
#enum Rarity {Common, Uncommon, Rare, Epic, Legendary}
#@export var expansion:String #maybe will make an enum or some kind of class or grouping classification to implement expansions in the future
#
#var card:Card
#var card_type#:Variant.Type #if it's a permanent or spell?

func start():
	super()

## allows the card to be aware of the relevant triggers
func update_triggers():
	super()
