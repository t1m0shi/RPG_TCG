class_name PermanentCard_old
extends Card

@export var target:TargetComponent #makes it targetable

signal entered_battlefield(source:PermanentCard)
signal leave_battlefield(source:PermanentCard)

func _ready():
	super()
	#target = TargetComponent.new()
	#add_child(target)

func _on_played(card):
	#if casted_successfully():
		#entered_battlefield.emit(self)
	pass
