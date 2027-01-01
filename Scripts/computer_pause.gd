extends Node3D



# COMPUTER CLICKING SETTINGS

# Used for checking if the mouse is inside the Area3D.
var is_mouse_inside = false
# The last processed input touch/mouse event. To calculate relative movement.
var last_event_pos2D = null
# The time of the last event in seconds since engine start.
var last_event_time: float = -1.0

@onready var node_viewport = $SubViewport
@onready var viewport_Control = $Control
@onready var node_quad = $"Quad Front Comp"
@onready var node_area = $"Quad Front Comp/Area3D"










@onready var normal_settings = $"Pause Menu/Normal Settings"
@onready var linux_settings = $"Pause Menu/Linux Settings"





@onready var pause_menu = $"Pause Menu"
@onready var subviewport = $SubViewport
@onready var output_text = $"Pause Menu/Linux Settings/Middle Panel/Output Text"

var start_text : Array

var resume_text : Array
var settings_text : Array
var quit_to_menu_text : Array

var random_delay : float

var of = Vector2(0.0,0.0)


# Scrollbar variables
var initial_settings_ctrl_pos
var settings_ctrl_lerp_pos
@onready var safe_zone_control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone"
@onready var settings_control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Control"
var settings_ctrl_node_distance = 0 # how far down the control with all settings is
var settings_ctrl_node_distance_max

	# Scrollbar variables
@onready var scroll_bar = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar"
var initial_scroll_button_pos
@onready var scroll_button = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar/Scroll Button"
var scroll_button_lerp_pos
var scroll_Button_Pressed = false
var scroll_button_distance = 0 # how far down the button cirlc thing on the scrollbar is
var scroll_button_distance_max
var button_scrolling = false # checks if we are using the little circle thingie or the scrollbar. true if so

var in_scrollable_region = false

	# Misc Variables

var settings_opened = false

@onready var button_control = $"Pause Menu/Normal Settings/Panel/Button Control"
var button_control_side_pos
var center_position

@onready var top_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Top"
@onready var bot_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Bot"
var fade_distance = 200
var top_fade_mult
var bot_fade_mult

var scroll_step
var control_step


@onready var quit_to_menu_timer = $"Pause Menu/Normal Settings/Panel/Button Control/Quit to Menu/Quit To Menu Timer"




var cis = Color(1,1,1,1)
var trans = Color(1,1,1,0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	node_area.mouse_entered.connect(_mouse_entered_area)
	node_area.mouse_exited.connect(_mouse_exited_area)
	node_area.input_event.connect(_mouse_input_event)
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	pause_menu.reparent(subviewport)
	
	
	center_position = find_child("Center").global_position
	button_control_side_pos = button_control.global_position
	
	
	# inital positions for these nodes used later
	initial_settings_ctrl_pos = settings_control.position
	settings_ctrl_lerp_pos = settings_control.position
	
	initial_scroll_button_pos = scroll_button.position
	scroll_button_lerp_pos = scroll_button.position
	
	
	# We get how long the settings thing is and minus the safe zone control size else the bottom would be nothing
	settings_ctrl_node_distance_max = settings_control.size.y - safe_zone_control.size.y
	# Since the button is long, we minus the button size so that the button doesnt pass the bar length
	scroll_button_distance_max = scroll_bar.size.y - scroll_button.size.y
	top_fade_mult = 0
	bot_fade_mult = 1
	
	# We get the pixel ratio between 1 pixel on scroll bar and x pixels for the control step
	# we minus the scroll button size to the scroll bar size else the button would need to go farther than the bar
	control_step = settings_control.size.y / (scroll_bar.size.y + 60) # 60 is the magic number
	# We are having issues of it scrolling late but when it reaches the end its the end now
	# So that means what? Is this the plus c from ap stats all over again?
	# So maybe the issue is in the actual scrolling stuff
	# The step is wrong so yeah
	# seems the step is overstepping so maybe
	# with only scrollbar size it is nearly the right size but slightly undershooting it
	# Why is it undershooting? rounding error maybe?
	# ill have a magic number for now as a fix
	
	
	
	start_text = [
		"Textra OS Week 9",
		"Copyright ©️ Textra Productions. Rights Not Reserved :P",
		"",
		"root | computer | paused> "
	]
	
	resume_text = [
		"Resuming Functions",
		"Functionality Resumed"
	]
	
	settings_text = [
		"Preparing Settings",
		"Settings Commands: ",
		"
		Gameplay
		Audio
		Misc"
	]
	
	quit_to_menu_text = [
		"Command Recieved",
		"Returning to Menu",
		"Pass"
	]
	
	#output_text.append_text("Textra OS")
	
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Generates a random number. this will be used in linux when loading commands
	random_delay = randf_range(0.1, 1.1)
	
	if button_scrolling == true:
		scroll_button.position.y = lerp(scroll_button.position.y, settings_control.get_global_mouse_position().y - of.y, delta * 5)
		settings_ctrl_lerp_pos.y = initial_settings_ctrl_pos.y - (scroll_button.position.y * control_step)
		settings_control.position.y = lerp(settings_control.position.y, settings_ctrl_lerp_pos.y, delta * 5)
		
		# we need to add steps to the scroll bar then and then rely on lerpin the scroll bar
		# 
		# 
	elif button_scrolling == false:
		# We have the button control also move based on how many steps the settings control is
		# We do that by dividing the settings control position by the step size to get how many steps
		
		
		settings_control.position.y = lerp(settings_control.position.y, settings_ctrl_lerp_pos.y, delta * 5)
		scroll_button.position.y = (settings_control.position.y - initial_settings_ctrl_pos.y) / -control_step
		#scroll_button.position.y = lerp(scroll_button.position.y, )
		
		# Scrolling needs to be determinated by the previous scrolling work
		# it scrolls using mouse but i need it also is choppy
		# maybe a lerp? 2 layers of lerp
		# we will get an additional lerp scrollbar position
		# we then can adjust that one and have everything lerp?
		
		# There are issues here but. uggh
		# When released it drags behind? sihaiga ighaig
		# so maybe i have a lerp for that one as well
		# We can check so that when we are using button scroll we lerp?
		# else we just use the settings control
		# maybe we can lerp the scroll to the mouse position?
		# the issue seems to be because when i stop button scrolling
		# maybe everything will rely on the scroll bar?
		# instead of having seperate things i can just hsve everything rely on the scrollbar position
		# this way, i dont have to make the scroll button position rely on the settings control position
		# so thats the game plan
		# 
	
	scroll_button.position.y = clamp(scroll_button.position.y, 0, scroll_button_distance_max)
	settings_control.position.y = clamp(settings_control.position.y, -settings_control.size.y - initial_settings_ctrl_pos.y, initial_settings_ctrl_pos.y)
	
	
	
	
	top_fade_mult = -(settings_control.position.y - initial_settings_ctrl_pos.y) / -initial_settings_ctrl_pos.y
	bot_fade_mult = (settings_control.position.y + (settings_ctrl_node_distance_max - initial_settings_ctrl_pos.y)) / -initial_settings_ctrl_pos.y
	
	top_fade_mult = clamp(top_fade_mult, 0, 1)
	bot_fade_mult = clamp(bot_fade_mult, 0, 1)
	
	top_fade.modulate = Color(1,1,1, 1 * top_fade_mult)
	bot_fade.modulate = Color(1,1,1, 1 * bot_fade_mult)
	
	
	
	
	
	
	if settings_opened == true:
		#settings_control.modulate = lerp(settings_control.modulate, cis, delta * 3)
		safe_zone_control.modulate = lerp(safe_zone_control.modulate, cis, delta * 3)
		button_control.global_position.x = lerp(button_control.global_position.x, button_control_side_pos.x, delta * 3)
	else:
		#settings_control.modulate = lerp(settings_control.modulate, trans, delta * 3)
		safe_zone_control.modulate = lerp(safe_zone_control.modulate, trans, delta * 3)
		button_control.global_position.x = lerp(button_control.global_position.x, center_position.x - button_control.size.x / 2, delta * 3)
	
	
	
	pass



func _mouse_entered_area():
	is_mouse_inside = true


func _mouse_exited_area():
	is_mouse_inside = false


func _unhandled_input(event):
	# Check if the event is a non-mouse/non-touch event
	for mouse_event in [InputEventMouseButton, InputEventMouseMotion, InputEventScreenDrag, InputEventScreenTouch]:
		if is_instance_of(event, mouse_event):
			# If the event is a mouse/touch event, then we can ignore it here, because it will be
			# handled via Physics Picking.
			return
	node_viewport.push_input(event)


func _mouse_input_event(_camera: Camera3D, event: InputEvent, event_position: Vector3, _normal: Vector3, _shape_idx: int):
	# Get mesh size to detect edges and make conversions. This code only support PlaneMesh and QuadMesh.
	var quad_mesh_size = node_quad.mesh.size

	# Event position in Area3D in world coordinate space.
	var event_pos3D = event_position

	# Current time in seconds since engine start.
	var now: float = Time.get_ticks_msec() / 1000.0

	# Convert position to a coordinate space relative to the Area3D node.
	# NOTE: affine_inverse accounts for the Area3D node's scale, rotation, and position in the scene!
	event_pos3D = node_quad.global_transform.affine_inverse() * event_pos3D

	# TODO: Adapt to bilboard mode or avoid completely.

	var event_pos2D: Vector2 = Vector2()

	if is_mouse_inside:
		# Convert the relative event position from 3D to 2D.
		event_pos2D = Vector2(event_pos3D.x, -event_pos3D.y)

		# Right now the event position's range is the following: (-quad_size/2) -> (quad_size/2)
		# We need to convert it into the following range: -0.5 -> 0.5
		event_pos2D.x = event_pos2D.x / quad_mesh_size.x
		event_pos2D.y = event_pos2D.y / quad_mesh_size.y
		# Then we need to convert it into the following range: 0 -> 1
		event_pos2D.x += 0.5
		event_pos2D.y += 0.5

		# Finally, we convert the position to the following range: 0 -> viewport.size
		event_pos2D.x *= node_viewport.size.x
		event_pos2D.y *= node_viewport.size.y
		# We need to do these conversions so the event's position is in the viewport's coordinate system.

	elif last_event_pos2D != null:
		# Fall back to the last known event position.
		event_pos2D = last_event_pos2D

	# Set the event's position and global position.
	event.position = event_pos2D
	if event is InputEventMouse:
		event.global_position = event_pos2D

	# Calculate the relative event distance.
	if event is InputEventMouseMotion or event is InputEventScreenDrag:
		# If there is not a stored previous position, then we'll assume there is no relative motion.
		if last_event_pos2D == null:
			event.relative = Vector2(0, 0)
		# If there is a stored previous position, then we'll calculate the relative position by subtracting
		# the previous position from the new position. This will give us the distance the event traveled from prev_pos.
		else:
			event.relative = event_pos2D - last_event_pos2D
			event.velocity = event.relative / (now - last_event_time)

	# Update last_event_pos2D with the position we just calculated.
	last_event_pos2D = event_pos2D

	# Update last_event_time to current time.
	last_event_time = now

	# Finally, send the processed input event to the viewport.
	node_viewport.push_input(event)


# func rotate_area_to_billboard():
	#var billboard_mode = node_quad.get_surface_override_material(0).params_billboard_mode

	# Try to match the area with the material's billboard setting, if enabled.
	#if billboard_mode > 0:
		## Get the camera.
		#var camera = get_viewport().get_camera_3d()
		## Look in the same direction as the camera.
		#var look = camera.to_global(Vector3(0, 0, -100)) - camera.global_transform.origin
		#look = node_area.position + look

		# Y-Billboard: Lock Y rotation, but gives bad results if the camera is tilted.
		#if billboard_mode == 2:
			#look = Vector3(look.x, 0, look.z)
#
		#node_area.look_at(look, Vector3.UP)
#
		## Rotate in the Z axis to compensate camera tilt.
		#node_area.rotate_object_local(Vector3.BACK, camera.rotation.z)





















func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if (event as InputEventMouseButton).button_index == MOUSE_BUTTON_WHEEL_UP:
			
			#settings_control.position.y -= control_step * 10
			settings_ctrl_lerp_pos.y -= control_step * 10
			#scroll_button.position.y -= control_step * 5
			print("UP UP UP THIS IS OUR MOMENT, KOREAN KOREAN KOREAN, GONNA BE GONNA BE GOLDEN")
			
		if (event as InputEventMouseButton).button_index == MOUSE_BUTTON_WHEEL_DOWN:
			
			#settings_control.position.y += control_step * 10
			settings_ctrl_lerp_pos.y += control_step * 10
			#scroll_button.position.y += control_step * 5
			print("ITS GOING DOWN, SOMETHING LYRICS AND DANCING, ITS GOING DOWN")
			
		
	
	pass




func _on_button_button_down() -> void:
	button_scrolling = true
	of = scroll_button.get_global_mouse_position() - scroll_button.position


func _on_button_button_up() -> void:
	button_scrolling = false


func _on_safezone_mouse_entered() -> void:
	in_scrollable_region = true
	# This isnt working. I dont know why but the control isnt detecting if im in a scrolling region
	# The layer doesnt have an effect as listed
		# I checked the control and it seems that mouse filter or z index dont do nothing
		# nvm after converting everyting to pass mouse filter it works now


func _on_safezone_mouse_exited() -> void:
	in_scrollable_region = false


func _on_resume_game_pressed() -> void:
	get_tree().paused = false


func _on_settings_pressed() -> void:
	settings_opened = !settings_opened


func _on_quit_to_menu_pressed() -> void:
	# Fade transition
	# and then change scene thing
	
	# adjust this later so it has fade and stuff
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	
	pass # Replace with function body.
