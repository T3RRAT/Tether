extends Node3D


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
#@onready var crtFilter = $"SubViewport/Control/CRT Filter"
@onready var crtFilter = $"Control/CRT Filter"

@onready var tabs = $TabContainer
@onready var subviewport = $SubViewport
@onready var shipTab = $SubViewport/TabContainer/Ship
@onready var powerTab = $TabContainer/Power
@onready var click_Captcha = $"SubViewport/TabContainer/Ship/Minigames/Click Captcha"
@onready var game = $"../.."
@onready var comp_Glow = $"Computer Glow"
@onready var redirectPower = 's'

@onready var pause_Menu = $"Pause Menu"

@onready var return_timer = $"Pause Menu/Return to Menu/Return Timer"


func _ready():
	node_area.mouse_entered.connect(_mouse_entered_area)
	node_area.mouse_exited.connect(_mouse_exited_area)
	node_area.input_event.connect(_mouse_input_event)

	#viewport_Control.reparent(node_viewport)
	#crtFilter.visible = true
	

	# If the material is NOT set to use billboard settings, then avoid running billboard specific code
	#if node_quad.get_surface_override_material(0).billboard_mode == BaseMaterial3D.BillboardMode.BILLBOARD_DISABLED:
		#set_process(false)
	
	tabs.reparent(subviewport)
	pause_Menu.reparent(subviewport)
	tabs.visible = true
	pause_Menu.visible = false


func _process(_delta):
	# NOTE: Remove this function if you don't plan on using billboard settings.
	# rotate_area_to_billboard()
	
	# game.collectionPower = 
	
	
	
	#comp_Glow.area_texture = node_viewport.get_texture()
	
	#comp_Glow.area_texture = node_viewport.get
	
	if game.paused == true:
		
		# Computer will track if its paused, we shall then switch visibility on either thingie. 
		# either the tabs or the pause
		#print("not gaming")
		tabs.visible = false
		pause_Menu.visible = true
		
		
	elif game.paused == false:
		#print("gaming")
		tabs.visible = true
		pause_Menu.visible = false
	
	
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











# Custom Functionality
func changeComputerTab(direction):
	#tabs.current_tab = tabs.current_tab + direction
	tabs.call("change_Tab_Outside", direction)
	pass

func get_if_charging():
	return (powerTab.charging)

# Functions that call functions in shipTab
func callNumberChange(number):
	if tabs.currentTab == 0:
		pass
	elif tabs.currentTab == 1:
		shipTab.call("changeShipPosition", number)
	elif tabs.currentTab == 2:
		pass

func callChangeTrueShipPosition():
	if game.paused == false:
		shipTab.call("confirmRepositionMinigame")


# Functions that inner scenes call
func click_Captcha_Finished():
	game.call("clickCap_Computer_Game")

func check_if_tut_true():
	return (game.tut)


func _on_return_to_menu_pressed() -> void:
	
	return_timer.start()
	game.transitionBack = true
	game.inCutscene = true
	


func _on_return_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")


func _on_settings_pressed() -> void:
	print("settings opened")


func _on_resume_pressed() -> void:
	print("resumed")
	game.paused = false
	pass # Replace with function body.
