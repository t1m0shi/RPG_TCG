#Static class to handle dice rolls and animations for those
class_name DiceRoller
extends Node

static func roll_dice(sides:int) -> int:
	#play some animation
	var roll = randi_range(1, sides)
	return roll

static func roll_with_advantage(sides:int) -> int:
	var roll1 = roll_dice(sides)
	var roll2 = roll_dice(sides)
	#play select better animation/sound
	return max(roll1, roll2)

static func roll_with_disadvantage(sides:int) -> int:
	var roll1 = roll_dice(sides)
	var roll2 = roll_dice(sides)
	#play select worse animation/sound
	return min(roll1, roll2)

##determines whether you crit 
static func calc_crit(chance:float) -> bool:
	return randf_range(0.0, 100) < chance
