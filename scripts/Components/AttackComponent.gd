class_name AttackComponent
extends Resource

@export_category("Attack")
@export var attack_dice:int #eg d4

@export var attack_bonus:int = 0 # eg the + 1 on a dice roll
@export var advantage:bool = false
@export var disadvantage:bool = false
@export_range(0, 100, 1) var crit_chance#:int = 0 #%
@export var crit_damage:float = 200.0 #%, base increase

@export_group("Attack Mods")
@export var attack_dice_boost:int #eg goes from d4 -> d5
@export var attack_mod:int = 0 #usually a buff or debuff at the end of the calculation


var source:UnitCard
var parent

func get_attack_data() -> Dictionary:
	return {
		"attack dice": get_attack_dice(), #maybe make this color change if boost is >0 or red if debuffed
		"attack bonus": attack_bonus,
		"attack mod": attack_mod,
		"crit chance": crit_chance,
		"crit damage": crit_damage
	}
	
func get_attack_dice() -> int:
	return attack_dice + attack_dice_boost
	
func calc_damage() -> int: #maybe extract the dice rolling to a dice roller scene for animations and stuff later
	var roll = 0
	if advantage and not disadvantage:
		roll = DiceRoller.roll_with_advantage(get_attack_dice())
	elif not advantage and disadvantage:
		roll = DiceRoller.roll_with_disadvantage(get_attack_dice())
	else: #not buffed/debuffed, and if you have both adv/dis they cancel out (they might have diff durations so just soft cancel)
		roll = DiceRoller.roll_dice(get_attack_dice())
	var total =  roll + attack_bonus + attack_mod
	#if DiceRoller.calc_crit(crit_chance):
		##play crit animation
		#total = total * (crit_damage/100)
	if total < 0:
		return 0
	else:
		return total
	

func attack(target:TargetComponent):
	#play attack animations here maybe
	target.get_target().health.take_damage(source, calc_damage())
