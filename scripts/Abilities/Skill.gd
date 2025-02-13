class_name Skill
extends CardData

@export var skill_name:String
@export var ability:Ability
var player:Player

func _ready():
	super()
	#attach_triggers()
	player = card.card_owner
	
#func attach_triggers():
	#for effect in ability:
		#player.connect(ability.trigger, ability._on_trigger_ability)
