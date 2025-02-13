##Handles what effects need what parameters?
class_name EffectDataHandler
extends Node

class HealedEventData:
	extends RefCounted
	
	var source 
	var target
	var amount
