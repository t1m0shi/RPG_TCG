class_name PhysicalCard
extends Area2D

var attachedto:Card

#region Card Labels
@onready var card_texture: TextureRect = $Art
@onready var shadow = $Shadow
@onready var name_label = $NameLabel
@onready var cost_label = $CostLabel
@onready var attack_label = $AttackLabel
@onready var type_label = $TypeLabel #permanent, spell, etc
@onready var abilities_label = $AbilitiesLabel
@onready var health_container = $HealthContainer
@onready var speed_label = $SpeedLabel
#endregion

var hand:HBoxContainer
var can_move = false
var in_deck = true
#@onready var collision_shape = $DestroyArea/CollisionShape2D


#region Physics Variables
@export_group("Physics")
@export var angle_x_max: float = 15.0
@export var angle_y_max: float = 15.0
@export var max_offset_shadow: float = 50.0

@export_group("Oscillator")
@export var spring: float = 600# = 300
@export var damp: float = 30# = 50.0
@export var velocity_multiplier: float = 0.5# = 2.0

var displacement_x: float = 0.0 
var displacement_y: float = 0.0
var oscillator_velocity_x: float = 0.0
var oscillator_velocity_y: float = 0.0

var tween_rot: Tween
var tween_hover: Tween
var tween_destroy: Tween
var tween_handle: Tween

var last_mouse_pos: Vector2
var mouse_velocity: Vector2
var following_mouse: bool = false
var last_pos: Vector2
var velocity: Vector2
#endregion

#region GUI stuff
var original_pos:Vector2
var orig_pos_set = false
var original_scale: Vector2
var mouse_hovering = false
var toolip_visible = false
var parallax_size

@export var boardsnap_pos:Vector2
#endregion


func _ready() -> void:
	# Convert to radians because lerp_angle is using that
	angle_x_max = deg_to_rad(angle_x_max)
	angle_y_max = deg_to_rad(angle_y_max)
	original_scale = Vector2(card_texture.scale.x, card_texture.scale.y)
	hand = find_parent("TestPlayer").find_child("Hand") #TODO fix this path?
	#original_pos = global_position
	#collision_shape.set_deferred("disabled", true)
	#Signals.card_drawn.connect(_on_draw)
	#Signals.card_played.connect(_on_played)
	reset_parallax()

func _process(delta: float) -> void:
	if can_move and not in_deck:
		rotate_velocity(delta)
		follow_mouse(delta)
	handle_shadow(delta)

func update_label(label:RichTextLabel, what:String):
	label.text = what

func _on_played():
	#lock movement
	can_move = false
	
func _on_draw():
	can_move = true
	in_deck = false

#region GUI/physics stuff

#func destroy() -> void:
	#card_texture.use_parent_material = true
	#if tween_destroy and tween_destroy.is_running():
		#tween_destroy.kill()
	#tween_destroy = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	#tween_destroy.tween_property(material, "shader_parameter/dissolve_value", 0.0, 2.0).from(1.0)
	#tween_destroy.parallel().tween_property(shadow, "self_modulate:a", 0.0, 1.0)


func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton: handle_mouse_click(event)
	if not in_deck: parallax_inspect(event)


func rotate_velocity(delta: float) -> void:
	if not following_mouse: return
	#var center_pos: Vector2 = global_position - (parallax_size/2.0)
	#print("Pos: ", center_pos)
	#print("Pos: ", last_pos)
	# Compute the velocity
	velocity = (position - last_pos) / delta
	#clampf(velocity.x, -100, 100)
	#clampf(velocity.y, -100, 100)
	if absf(velocity.x) <200:  velocity.x = 0
	if absf(velocity.y) <30:  velocity.y = 0
	#velocity.clamp(Vector2(-100, 100), Vector2(-100, 100))
	#print(velocity)
	last_pos = position
	
	oscillator_velocity_x += velocity.normalized().x * velocity_multiplier
	oscillator_velocity_y += velocity.normalized().y * velocity_multiplier
	
	# Oscillator stuff
	var force_x = -spring * displacement_x - damp * oscillator_velocity_x
	oscillator_velocity_x += force_x * delta
	displacement_x += oscillator_velocity_x * delta
	
	var force_y = -spring * displacement_y - damp * oscillator_velocity_y
	oscillator_velocity_y += force_y * delta
	displacement_y += oscillator_velocity_y * delta
	
	#print(displacement)
	#rotation = displacement_x#/2
	
	
	if tween_rot and tween_rot.is_running():
		tween_rot.kill()
	tween_rot = create_tween().set_ease(Tween.EASE_OUT_IN).set_trans(Tween.TRANS_ELASTIC).set_parallel(true)
	tween_rot.tween_property(card_texture.material, "shader_parameter/y_rot", clampf(-force_x, -20, 20), 0.5)
	tween_rot.tween_property(card_texture.material, "shader_parameter/x_rot", clampf(force_y, -20, 20), 0.5)

func handle_shadow(delta: float) -> void:
	# Y position is enver changed.
	# Only x changes depending on how far we are from the center of the screen
	var center: Vector2 = get_viewport_rect().size / 2.0
	var distance: float = global_position.x - center.x
	
	shadow.position.x = lerp(0.0, -sign(distance) * max_offset_shadow, abs(distance/(center.x)))

func follow_mouse(delta: float) -> void:
	if not following_mouse: return
	var mouse_pos: Vector2 = get_global_mouse_position()
	global_position = mouse_pos# - (parallax_size/2.0)

func handle_mouse_click(event: InputEvent) -> void:
	#print("following", following_mouse)
	#if not event is InputEventMouseButton: return
	#if event.button_index == MOUSE_BUTTON_LEFT:
		#if event.is_pressed():# and not following_mouse:
		
	#if I click left click make it sticky to my mouse, then click again to place
	if Input.is_action_just_pressed("left_click"): #and not in hand
		following_mouse = true
		if not orig_pos_set:
			original_pos = global_position
			orig_pos_set = true
	
	elif Input.is_action_just_pressed("right_click"):
		if following_mouse:
			following_mouse = false
			global_position = original_pos
			reset_rotation()
		else:
			toggle_tooltip()
		
	elif following_mouse and (Input.is_action_just_released("left_click")):
		if not is_mouse_over_hand():
			print("mouse not hand")
			place_card()
		else:
			print("mouse in hand")
	
func toggle_tooltip():
	#could probably just toggle the actual visibility of the tooltip on the card instead of the bool
	toolip_visible = !toolip_visible
	print(toolip_visible)
		
func place_card():
	#print("placing card")
	#attach to a board space
	global_position = boardsnap_pos
	original_pos = boardsnap_pos
	can_move = false
	following_mouse = false

#func _on_gui_input(event: InputEvent) -> void:
	#if event is InputEventMouseButton: handle_mouse_click(event)
	#if not in_deck: parallax_inspect(event)
	
func parallax_inspect(event:InputEvent) -> void:
	# Don't compute rotation when moving the card or after sending it back
	if following_mouse or not mouse_hovering: return
		
	# Handles rotation
	# Get local mouse pos
	var mouse_pos: Vector2 = get_global_mouse_position()#get_local_mouse_position()
	#print("Mouse: ", mouse_pos)
	#print("Card: ", position + parallax_size)
	var center_offset: Vector2 = (global_position ) - mouse_pos #x, 70-70, y 80-80
	#print(center_offset)

	var size_ = parallax_size * scale * card_texture.scale
	var lerp_val_x: float = remap(center_offset.x, -size_.x, size_.x, 0, 1)
	var lerp_val_y: float = remap(center_offset.y, -size_.y, size_.y, 0, 1)
	#print(Vector2(lerp_val_x, lerp_val_y))

	var rot_x: float = rad_to_deg(lerp_angle(-angle_x_max, angle_x_max, lerp_val_x)) #+ rad_to_deg(angle_x_max)
	var rot_y: float = rad_to_deg(lerp_angle(angle_y_max, -angle_y_max, lerp_val_y)) #- rad_to_deg(angle_y_max)
	#print("Rot x: ", rot_x)
	#print("Rot y: ", rot_y)
	
	card_texture.material.set_shader_parameter("x_rot", rot_y)
	card_texture.material.set_shader_parameter("y_rot", rot_x)

func reset_parallax():
	parallax_size = card_texture.size * card_texture.scale

func _on_mouse_entered() -> void:
	#print('entered')
	#if following_mouse : return
	if not in_deck:
		grow_card(1.4)
	mouse_hovering = true

func _on_mouse_exited() -> void:
	if not in_deck:
		#print('exited')
		reset_rotation()
		reset_scale()
		reset_parallax()
	mouse_hovering = false
	#if following_mouse : return

func reset_rotation():
	# Reset rotation
	if tween_rot and tween_rot.is_running():
		tween_rot.kill()
	tween_rot = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK).set_parallel(true)
	tween_rot.tween_property(card_texture.material, "shader_parameter/x_rot", 0.0, 0.5)
	tween_rot.tween_property(card_texture.material, "shader_parameter/y_rot", 0.0, 0.5)
	
	if tween_handle and tween_handle.is_running():
		tween_handle.kill()
	tween_handle = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween_handle.tween_property(self, "rotation", 0.0, 0.3)

func reset_scale():
	if tween_hover and tween_hover.is_running():
		tween_hover.kill()
	tween_hover = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween_hover.tween_property(card_texture, "scale", original_scale, 0.2)
	#lerp(parallax_size *  scale * card_texture.scale * scale_amt, parallax_size, 0.2)
	reset_parallax()

func grow_card(scale_amt:float):
	if tween_hover and tween_hover.is_running():
		tween_hover.kill()
	tween_hover = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC).set_parallel(true)
	#tween_hover.tween_property(card_texture, "scale", Vector2(1.2, 1.2),1)
	tween_hover.tween_property(card_texture, "scale", original_scale * scale_amt, 0.2)
	#tween_hover.tween_property(parallax_size, "scale", original_scale * scale_amt, 0.2)
	#parallax_size = parallax_size * scale_amt
#	call_deferred(func ():%CardCollider.transform.scale *= scale_amt)

func is_mouse_over_hand() -> bool:
	return hand.get_rect().has_point(get_global_mouse_position())
	


#endregion


func _on_body_entered(body:StaticBody2D): ##collides with board hex
	if body.is_in_group("boardSpace"):
		var selecting = body as BoardHex
		selecting.hovering(true)
		boardsnap_pos = selecting.position
		#print("I hit a board space here " + str(body.get_global_transform().origin))
		


func _on_body_exited(body):
	if body.is_in_group("boardSpace"):
		var selecting = body as BoardHex
		selecting.hovering(false)
