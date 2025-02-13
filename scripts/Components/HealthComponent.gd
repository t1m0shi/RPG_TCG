class_name HealthComponent
extends Resource
## Component that handles the health of either a unit or player

@export_category("Health")
@export var curr_hp:int
@export var max_hp:int = 20
@export var shield:int = 0
@export var armor:int = 0 #usually small values like 1 or 2 since it's flat damage reduction
#var source ##who the unit is taking damage or healing from
var parent ##who this component is attached to

func start(par):
	curr_hp = max_hp
	parent = par

func take_damage(source, damage:int) -> Dictionary:
	#hit shield before health
	var absorbed = min(damage, shield)
	#play shield strike animation
	shield -= absorbed
	damage -= absorbed
	#reduce damage by armor amt
	damage -= armor
	if damage <= 0:
		#play some like dampening animation
		return {
			"shield absorbed:" : absorbed,
			"damage dealt": 0
		}
	
	#hit the hp finally
	#play the damage animation
	curr_hp -= damage
	Signals.damage_dealt.emit({"source":source, "parent":parent, "amount":damage}) #still counts as dealing damage if ==0 since you're still dealing damage to the shield
	if curr_hp <= 0:
		#print("You have %s health left!" % curr_hp)
		parent.die() #if unit, does death stuff, if player, game ends
	return {
		"shield absorbed:" : absorbed,
		"damage dealt": damage
	}

func heal(source, amount:int) -> Array[int]:
	#need to implement targets
	var missing_hp = max_hp - curr_hp
	var healing = min(amount, missing_hp)
	if healing > 0:
		Signals.healed.emit({"source":source, "parent":parent, "amount":amount}) #need to make the correct part of this the target, not the healthcomponent. getparent?()
	var overheal = max(0, amount - missing_hp)
	if overheal > 0:
		Signals.overhealed.emit({"source":source, "parent":parent, "amount":amount})
	curr_hp += healing
	return [healing, overheal]
