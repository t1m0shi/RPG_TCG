##Class that handles the stack during battle
#class_name TheStack
extends Node

@export var stack:Array[Ability]
#TODO implement ability's ability to show visually in the stack


func put_on_stack(ability:Ability):
	stack.append(ability)
	#stack.add_child(ability)

func resolve_stack():
	#resolve the next piece of the stack
	for ability in stack.size():
		stack.pop_back().resolve_ability()

func resolve_stack_backwards():
	for ability in stack.size():
		stack.pop_front().resolve_ability()

##if a spell or ability gets countered, assume the counter finds the index itself by pointing at it in the visual stack
func remove_from_stack(index):
	#await animation
	stack.remove_at(index)
