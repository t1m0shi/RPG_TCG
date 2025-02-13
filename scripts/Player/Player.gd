class_name Player
extends Node

@export_category("Player Base Stats")
@export var player_name:String #displayed Username
@export var health:HealthComponent #handles healing/taking damage
@export var mana:ManaComponent #handles mana usage
#@export var player_rank:Rank
@export var target:TargetComponent #used for getting targeted by cards
@export var main_deck:Deck #physical deck for the match that has units, spells, etc
@export var skill_deck:Deck #physical skill deck for the match
@export var money:MoneyComponent #handles currency
@export var experience:ExperienceComponent #handles exp and leveling
@export var drawer:DrawComponent
@export var heroPower:HeroPower
@export var death:PlayerDeathComponent

@export_group("Turn Stuff")
@export var has_initiative = false ##allows player to Engage and enter combat phase
@export var is_active = false ##allows player to make actions if they are the active player, otherwise they are waiting
@export var has_priority = false ##tracks which player starts a chain

@export_category("UI Stuff")
@export var player_view:PackedScene #gui for playing the game, holds cards etc
@export var hand:HBoxContainer

var fatigue:int = 0

func _ready():
	health.start(self)
	mana.start(self)
	experience.start(self)
	death.start(self)
	drawer.start(self)
	money.start(self)

func _input(event):
	#TODO delete this input draw stuff for testing
	if event is InputEventKey and event.is_released():
		var number:int = event.as_text_keycode() as int
		if number > 0: 
			drawer.draw_cards(number, main_deck)
			#print("drew %s cards", number)

func gain_fatigue():
	#animate fatigue
	print("Ouch, I gained a fatigue!")
	fatigue += 1
	health.take_damage(self, fatigue)
	print("I took %s fatigue damage", fatigue)
	
func die():
	death.die()

func use_hero_power(tar:TargetComponent):
	heroPower.use_power(self.mana, tar)
