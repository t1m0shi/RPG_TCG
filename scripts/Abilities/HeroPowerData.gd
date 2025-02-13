class_name HeroPowerData
extends Resource

@export_category("Hero Power Stats")
@export var name:String
@export var cost:int = 2
@export var effect:Effect
@export var description:String
#@export var art:Sprite2D

@export_group("Stat mods")
@export var cost_mod:int = 0
#@export var animation:AnimatedSprite2D

var power_type:HeroPowerType
enum HeroPowerType {PASSIVE, ACTIVE}

func get_cost():
	return min(0, cost + cost_mod)

	
