class_name PermanentCard
extends Card

@export var target:TargetComponent #makes it targetable

signal entered_battlefield()
signal leave_battlefield()

func _ready():
	super()
	#target = TargetComponent.new()
	#add_child(target)

func _on_played(card):
	entered_battlefield.emit({"source":card_owner, "card": card})
