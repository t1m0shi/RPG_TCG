##this will manage the states for all players
class_name TurnManager
extends StateMachine

@export var available_actions:Array[Callable] = [] ##will change based on the player's turn state
var all_actions:Array[Callable] = [_pass, _engage, _cast_slow_spell, _cast_fast_spell, _cast_focus_spell, _cast_burst_spell, _play_permanent] ##player can do during morning/afternoon
var combat_actions:Array[Callable] = [_pass, _cast_slow_spell, _cast_fast_spell, _cast_focus_spell, _cast_burst_spell] ##player can do during combat
var reactions:Array[Callable] = [_pass, _cast_fast_spell, _cast_burst_spell] ##player can do during a reaction
var pass_actions:Array[Callable] = [_pass, _cast_slow_spell, _cast_fast_spell, _play_permanent, _use_hero_power] ##all actions that will cause active to move to next player
var nonpass_actions:Array[Callable] = [_cast_focus_spell, _cast_burst_spell]
#var has_priority = false
#var is_active_player = false
@export_category("Players")
@export var players:Array[Player] = [] ##list of players in the Battle
@export var active:Player ##which player is currently able to act
@export var starting:Player ##which player started the turn with initiative/priority/active

func _ready():
	pass #add all the players to the players list #tree.find_child("Players") then get_children() = players
	
	#assign one priority, active and initiative based on how many players there are
	players.shuffle()
	var roll = DiceRoller.roll_dice(players.size()) #d2 if 2 players, d4 if 4 etc to see which player goes first
	starting = players[roll-1] #will change every round
	starting.action.gain_initiative() #initiative will be true
	starting.action.gain_priority() #priority will be true
	#starting.actionComponent.gain_active #active will be true
	_make_active(starting)
	_make_starting(starting)
	#starting.action.is_starting = true
	

func _await_action():
	pass #wait for player to do something

func _change_priority():
	pass #make the next player have priority
	
func _engage():
	pass #go to combat mode
	
func _pass():
	pass #gives priority to other person and increases pass count
	
func _await_reaction():
	pass #waits for a reaction 
	
func _play_card(card:Card):
	card.play_card()

func _cast_slow_spell(spell:SpellCard):
	_play_card(spell)

func _cast_fast_spell(spell:SpellCard):
	_play_card(spell)
	
func _cast_focus_spell(spell:SpellCard):
	_play_card(spell)
	
func _cast_burst_spell(spell:SpellCard):
	_play_card(spell)

func _play_permanent(perm:PermanentCard):
	_play_card(perm)

func _get_next_player() -> Player:
	return players[active.get_index() + 1 % players.size()]

func _make_active(player:Player):
	player.action.gain_active()
	active = player

func _make_starting(player:Player):
	starting = player

func _use_hero_power(hp:HeroPower):
	pass
	#hp.use_power()
