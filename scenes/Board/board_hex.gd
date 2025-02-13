class_name BoardHex
extends StaticBody2D

@onready var hovered = %Hovered

func hovering(vis:bool):
	hovered.visible = vis
	
#func not_hover():
	#hovered.visible = false

func _on_mouse_entered():
	pass # Replace with function body.
