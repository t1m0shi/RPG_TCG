##Generic Class that determines the player's playstyle using a unique card pool and hero powers
class_name PlayerClassData
extends Resource

##cards that are available to that class
#@export var subclass:PlayerClassData #maybe add sublcasses later??
@export var class_cards:Array[CardData]
@export var class_hero_powers:Array[HeroPowerData]
#@export var allowed_regions:Array[Faction] #TODO implement factions. not sure if i'll allow every class to be any faction or not. might as well?
