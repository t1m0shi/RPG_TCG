class_name TargetComponent
extends Node

#what does a target need to have?
var _targetable:bool = true
var _parent:Node

func _ready():
	_parent = get_parent()

func get_target() -> Node:
	return _parent

func is_targetable() -> bool:
	return _targetable

func make_untargetable():
	_targetable = false
	
func make_targetable():
	_targetable = true
