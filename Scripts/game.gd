extends Node3D

@onready var gradient = $"2D Overlay/Gradient"
var transitionBack = false

var buttonInteract = false
var inRight = false
var inLeft = false
var pulsing = false
var captchaActive = false
var doorClose = false

var computerButtonOrgPos = null
var computerButtonLerpIn = null
var computerButtonLerpOut = null


var playerPosition
var playerRotation






var tut = true








var tether_Power_Drain = 0
var powerTransfering = false

var camLocation = 0
var shipPosition = 0
var computerState = -1
var inCutscene = false
var inUserInterface = false
var called_To_Change = 0



# Misc Objects
@onready var main = $Main

@onready var ambiance = $"Player Camera/Ambiance"
@onready var click_move_section_node = $"Click Move Section"
@onready var norm_listener = $"Player Camera/Normal Listener"


# Sea Angel Objects
@onready var sea_angel = $"Sea Angel"

# Player and Ship Objects
@onready var cam = $"Player Camera"
@onready var tCam = $"Tether Camera"
@onready var lightRight = %FlashLightRight
@onready var lightLeft = %FlashLightLeft
@onready var player = $"Player Lerp Position"
@onready var flashSound = $"Ship/Flash Sound"
@onready var door = $Ship/Door
@onready var light_container = $Ship/Lights
var doorClosePos = null
var doorOpenPos = Vector3(-2,0,2.6)

# Gameplay Important Objects
@onready var camMoveTimer = %"Cam Move Timer"
@onready var powerDrainTimer = %"Power Timer"
@onready var pulse_Timer = $"Player Timers/Pulse Timer"
@onready var pulse_Count = $"Player Timers/Pulse Count Timer"
var pulseCount = 0

# CSG Items

# Mesh crazy, these are put into an array or directory in godot stuff and accessed through it
@onready var cosmic_web = $"Cosmic Web"
@onready var l1 = $"Cosmic Web/Layer1"
@onready var l2 = $"Cosmic Web/Layer2"
@onready var l3 = $"Cosmic Web/Layer3"
@onready var l4 = $"Cosmic Web/Layer4"
@onready var l5 = $"Cosmic Web/Layer5"
@onready var l6 = $"Cosmic Web/Layer6"
@onready var l7 = $"Cosmic Web/Layer7"
@onready var l8 = $"Cosmic Web/Layer8"
@onready var l9 = $"Cosmic Web/Layer9"

var meshArray

# Computer Objects
@onready var computer_items = $"Computer Items"
@onready var computer = $"Computer Items/Computer"
@onready var computerDownPos = $"Computer Items/Computer Down Pos"
@onready var computerUpPos = $"Computer Items/Computer Up Pos"

# 2D Objects
@onready var buttonComputer = $"2D Overlay/Control/CanvasLayer/ComputerButton"
@onready var left_button = $"2D Overlay/Control/CanvasLayer/Left Button"
@onready var right_button = $"2D Overlay/Control/CanvasLayer/Right Button"
var lButtonOrg
var lButtonLerp
var rButtonOrg
var rButtonLerp


var darkColour = Color.BLACK
var lightColour = Color.WHITE_SMOKE
var scanningWebMaterial = StandardMaterial3D.new()
var notScanningMaterial = StandardMaterial3D.new()
@onready var cosmic_web_viewport = $"Cosmic Web/SubViewport"
@onready var cosmic_web_colour_ctrl = $"Cosmic Web/SubViewport/Colour Control"
var colourMult = 0


# Tutorial Items
@onready var tut_items = $"Click Move Section/Tutorial Items"
@onready var tut_items2d = $"Click Move Section/Tutorial Items/2D Tutorial Stuff"
@onready var tutorial_Cam = $"Click Move Section/Tutorial Items/Tut Cam"
@onready var tut_lerp = $"Click Move Section/Tutorial Items/Tut Camera Lerp"
@onready var tut_listener = $"Click Move Section/Tutorial Items/Tut Cam/tut listener"



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if Settings.skip_intro == true:
		tut = false
	
	if Settings.enable_mouse_movements == true:
		
		left_button.visible = true
		right_button.visible = true
		buttonComputer.visible = true
		
		pass
	else:
		
		left_button.visible = false
		right_button.visible = false
		buttonComputer.visible = false
		
		pass
	
	
	
	computer.powerTab.all_samples.connect(on_samples_completion)
	
	playerPosition = player.position
	playerRotation = player.rotation_degrees
	
	
	if tut == true:
		doorClose = true
		tut_items.visible = true
		tut_items2d.visible = true
		tut_listener.make_current()
		tutorial_Cam.make_current()
		light_container.visible = false
		computer_items.visible = false
	else:
		sea_angel.spawn_timer.start()
		ambiance.play()
		tut_items.visible = false
		tut_items2d.visible = false
		light_container.visible = true
		norm_listener.make_current()
	
	
	lightLeft.light_energy = 0
	lightRight.light_energy = 0
	
	
	computerButtonOrgPos = buttonComputer.position
	computerButtonLerpIn = computerButtonOrgPos + Vector2(0, 580)
	computerButtonLerpOut = computerButtonOrgPos - Vector2(0, 300)
	
	lButtonOrg = left_button.position
	lButtonLerp = lButtonOrg + Vector2(-200, 0)
	rButtonOrg = right_button.position
	rButtonLerp = rButtonOrg + Vector2(200, 0)
	
	
	
	# used later for accessing each layer of the mesh
	meshArray = {
		"l1": l1,
		"l2": l2,
		"l3": l3,
		"l4": l4,
		"l5": l5,
		"l6": l6,
		"l7": l7,
		"l8": l8,
		"l9": l9
	}
	
	
	
	doorClosePos = door.global_position
	doorOpenPos = doorClosePos - Vector3(1.5, 0, 0)
	
	
	scanningWebMaterial.emission_enabled = true
	scanningWebMaterial.emission_texture = cosmic_web_viewport
	notScanningMaterial.emission_enabled = true
	
	cosmic_web.visible = true
	l1.transparency = 1
	l2.transparency = 1
	l3.transparency = 1
	l4.transparency = 1
	l5.transparency = 1
	l6.transparency = 1
	l7.transparency = 1
	l8.transparency = 1
	l9.transparency = 1
	
	
	gradient.visible = true
	gradient.position.y = 1080.0
	
	player.rotation.x = 0
	
	
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#transition when starting game 
	if transitionBack == false:
		gradient.position.y = lerp(gradient.position.y, -512.0, 0.05)
	elif transitionBack == true:
		gradient.position.y = lerp(gradient.position.y, 1080.0, 0.1)
		buttonComputer.position = lerp(buttonComputer.position, computerButtonLerpOut, 0.1)
	
	# Settings items
	if Settings.enable_mouse_movements == true:
		left_button.visible = true
		right_button.visible = true
		buttonComputer.visible = true
	elif Settings.enable_mouse_movements == false:
		left_button.visible = false
		right_button.visible = false
		buttonComputer.visible = false
	
	
	
	if Info.expedition_portion == 0 || Info.expedition_portion == 1:
		
		# This is the left, right, and computer buttons used for movements
		if Settings.enable_mouse_movements == true:
			if inLeft == true || inUserInterface == true:
				left_button.position = lerp(left_button.position, lButtonLerp, delta * 6)
			else:
				left_button.position = lerp(left_button.position, lButtonOrg, delta * 6)
			if inRight == true || inUserInterface == true:
				right_button.position = lerp(right_button.position, rButtonLerp, delta * 6)
			else:
				right_button.position = lerp(right_button.position, rButtonOrg, delta * 6)
		
		# Camera Locations
		if camLocation == 0:
			playerRotationSetter(0)
			inLeft = false
			inRight = false
		elif camLocation == 1:
			playerRotationSetter(1)
			inRight = true
		elif camLocation == -1:
			playerRotationSetter(-1)
			inLeft = true
		elif camLocation == 2: # Location 2 refers to back of ship
			inLeft = true
			inRight = true
			playerRotationSetter(2)
		elif camLocation == 10: # In Computer
			inLeft = true
			inRight = true
		
		# Handles Cosmic Space Mesh
		if pulseCount == 0:
			colourMult = 255.0
		elif pulseCount > 0:
			# it says it cant convert argument 2 from int to float and float to int. what does this want?
			colourMult = lerp(colourMult, 0.0, delta * 1)
			cosmic_web_colour_ctrl.modulate = Color(round(colourMult),round(colourMult),round(colourMult))
			scanningWebMaterial.emission_texture = cosmic_web_colour_ctrl
		
		match pulseCount:
			0:
				# all materials shall be dark
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = lerp(l5.transparency, 1.0, delta * 3)
				l6.transparency = lerp(l6.transparency, 1.0, delta * 3)
				l7.transparency = lerp(l7.transparency, 1.0, delta * 3)
				l8.transparency = lerp(l8.transparency, 1.0, delta * 3)
				l9.transparency = lerp(l9.transparency, 1.0, delta * 3)
			1:
				# First layer begins
				l1.transparency = 0
			2:
				# 2nd Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = 0
			3:
				# 3rd Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = 0
			4:
				# 4th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = 0
			5:
				# 5th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = 0
			6:
				# 6th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = lerp(l5.transparency, 1.0, delta * 3)
				l6.transparency = 0
			7:
				# 7th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = lerp(l5.transparency, 1.0, delta * 3)
				l6.transparency = lerp(l6.transparency, 1.0, delta * 3)
				l7.transparency = 0
			8:
				# 8th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = lerp(l5.transparency, 1.0, delta * 3)
				l6.transparency = lerp(l6.transparency, 1.0, delta * 3)
				l7.transparency = lerp(l7.transparency, 1.0, delta * 3)
				l8.transparency = 0
			9:
				# 9th Layer
				l1.transparency = lerp(l1.transparency, 1.0, delta * 3)
				l2.transparency = lerp(l2.transparency, 1.0, delta * 3)
				l3.transparency = lerp(l3.transparency, 1.0, delta * 3)
				l4.transparency = lerp(l4.transparency, 1.0, delta * 3)
				l5.transparency = lerp(l5.transparency, 1.0, delta * 3)
				l6.transparency = lerp(l6.transparency, 1.0, delta * 3)
				l7.transparency = lerp(l7.transparency, 1.0, delta * 3)
				l8.transparency = lerp(l8.transparency, 1.0, delta * 3)
				l9.transparency = 0
		
		# Handle Camera Buttons
		if inCutscene == true:
			buttonComputer.position = lerp(buttonComputer.position, computerButtonLerpOut + Vector2(0, -200), delta * 6)
		elif inUserInterface == true:
			buttonComputer.position = lerp(buttonComputer.position, computerButtonLerpIn, delta * 6)
		
		# Handling Player Camera
		cam.rotation.x = lerp_angle(cam.rotation.x, player.rotation.x, 0.2)
		cam.rotation.y = lerp_angle(cam.rotation.y, player.rotation.y, 0.2)
		cam.rotation.z = lerp(cam.rotation.z, player.rotation.z, 0.1)
		
		# Debug Command
		if Input.is_action_just_pressed("Check"):
			if pulseCount >= 9:
				pulseCount = 0
			elif pulseCount < 9:
				pulseCount += 1
			print(pulseCount)
			
			
			gradient.position.y = 1080.0
		
		# Handles Door Closing and Openning
		if doorClose == true:
			door.global_position = lerp(door.global_position, doorClosePos, 0.2)
		elif doorClose == false:
			door.global_position = lerp(door.global_position, doorOpenPos, 0.2)
		
		# Handling Pulse Mechanic and Inputs
		if Input.get_action_strength("Confirm Action"):
			if camLocation == 0 && (pulsing == false) && tut == false:
				if inCutscene == false && inUserInterface == false:
					lightLeft.light_energy = 40
					lightRight.light_energy = 40
					pulsing = true
					
					flashSound.play(0.38) # Number is here to make sure flash sound isnt delayed
					# remember to change this when using new sfx
					pulse_Timer.start()
					pulse_Count.start()
					checkMonster()
			elif inUserInterface == true && called_To_Change <= 0 && tut == false:
				called_To_Change = called_To_Change + 1
				computer.call("callChangeTrueShipPosition")
				captchaActive = true
			# If we facing the back, we shall close da door
			# not sure why this isnt working
			elif camLocation == 2 && buttonInteract == false && tut == false:
				# alternate door location and activate a variable saying that security power is draining from dis
				doorClose = !doorClose
				interactionMade()
				print(doorClose)
		else:
			lightLeft.light_energy = lerp(lightLeft.light_energy, 0.0, delta * 6)
			lightRight.light_energy = lerp(lightRight.light_energy, 0.0, delta * 6)
		
		if Input.is_action_just_pressed("Go Left"):
			if inCutscene == false && buttonInteract == false:
				if inUserInterface:
					if captchaActive == false:
						computer.call("changeComputerTab", -1)
				elif inLeft == false:
					camLocation -= 1
					interactionMade()
		
		if Input.is_action_just_pressed("Go Right"):
			if inCutscene == false && buttonInteract == false:
				if inUserInterface:
					computer.call("changeComputerTab", 1)
					pass
				elif inRight == false:
					camLocation += 1
					interactionMade()
		if Input.is_action_just_pressed("Go Backwards"):
			if buttonInteract == false:
				
				if camLocation == 0:
					camLocation = 2
					interactionMade()
				elif camLocation == 2:
					camLocation = 0
					interactionMade()
				# Location 2 refers to back of ship
		if Input.is_action_just_pressed("Flip Computer"):
			if (camLocation == 0 || camLocation == 10) && buttonInteract == false && computer.call("get_if_charging") == false:
				computerState = computerState * -1
				if inLeft == false:
					inLeft = true
					inRight = true
				else:
					inLeft = false
					inRight = false
				interactionMade()
		
		# Computer Functionality
		if computerState == 1:
			computer.position.y = lerp(computer.position.y, computerDownPos.position.y, delta * 6)
			buttonComputer.position = lerp(buttonComputer.position, computerButtonLerpIn, delta * 6)
			
			#buttonLeft.position = lerp(buttonLeft.position, lButtonLerp, delta * 6)
			#buttonRight.position = lerp(buttonRight.position, rButtonLerp, delta * 6)
			
			camLocation = 10
			inUserInterface = true
		elif transitionBack == false:
			computer.position.y = lerp(computer.position.y, computerUpPos.position.y, delta * 6)
			buttonComputer.position = lerp(buttonComputer.position, computerButtonOrgPos, delta * 6)
			
			if camLocation == 10:
					camLocation = 0
			#buttonLeft.position = lerp(buttonLeft.position, lButtonOrg, delta * 6)
			#buttonRight.position = lerp(buttonRight.position, rButtonOrg, delta * 6)
			
			
			inUserInterface = false
		
		# Computer Tab Switching Using Number Keys
		if Input.is_action_just_pressed("One"):
			computer.call("callNumberChange", 1)
		if Input.is_action_just_pressed("Two"):
			computer.call("callNumberChange", 2)
		if Input.is_action_just_pressed("Three"):
			computer.call("callNumberChange", 3)
		if Input.is_action_just_pressed("Esc"):
			# so pausing the tree will pause most game functions. Now I just want to make the pause menu thing?
			# Ill pull up a seperate computer that is inside of the pause worker node that has process on always
			# this will not do anything. pause functions are inside of pause worker
			# Check the pause worker script
			pass
		
		
		
		
		# Handle Subtitles and Text
	elif Info.expedition_portion == 2:
		
		# So we want
		if Input.is_action_just_pressed("Esc"):
			
			# Pause menu is handled in the pause worker script
			
			pass
		pass
	
	
	
	pass



# Custom Functions
func checkMonster():
	
	if sea_angel.active == true:
		
		sea_angel.revealed()
		
	else:
		# maybe we could have random events
		
		pass
	
	pass

func on_samples_completion():
	Info.expedition_portion = 2
	match Info.expedition:
		0: # Test Place
			pass
		1: # Special cutscene and dialog
			pass
		2:
			pass
		3:
			pass
		4:
			pass
		5:
			pass
	
	sea_angel.active = false
	# Disable second monster
	# Disable mites
	# Power is already disabled, check computer script
	# Start the second part of the night
	
	pass

func playerRotationSetter(location):
	if tut == false:
		if location == 0:
			player.rotation_degrees = Vector3(15, 0, 0)
			tut_lerp.rotation_degrees = Vector3(0, 180, 0)
			#tut_lerp.rotate_y(180)
		elif location == -1:
			player.rotation_degrees = Vector3(7.5, 90, 0)
			tut_lerp.rotation_degrees = Vector3(0, -90, 0)
			#tut_lerp.rotate_y(-90)
		elif location == 1:
			player.rotation_degrees = Vector3(7.5, -110, 0)
			tut_lerp.rotation_degrees = Vector3(0, 90, 0)
			#tut_lerp.rotate_y(90)
		elif location == 2:
			player.rotation_degrees = Vector3(0, 180, 0)
			tut_lerp.rotation_degrees = Vector3(0, 0, 0)
			#tut_lerp.rotate_y(0)
		else: # yo what even is this shipPosition times location even for
			player.rotation_degrees = Vector3(0, 0, shipPosition * location)
	elif tut == true:
		if location == 0:
			#player.rotation_degrees = Vector3(0,0,0)
			tut_lerp.rotation_degrees = Vector3(0, 180, 0)
		elif location == -1:
			#player.rotation_degrees = Vector3(0,0,0)
			tut_lerp.rotation_degrees = Vector3(0, -90, 0)
		elif location == 1:
			#player.rotation_degrees = Vector3(0,0,0)
			tut_lerp.rotation_degrees = Vector3(0, 90, 0)
		elif location == 2:
			#player.rotation_degrees = Vector3(0,0,0)
			tut_lerp.rotation_degrees = Vector3(0, 0, 0)

func interactionMade():
	buttonInteract = true
	camMoveTimer.start()
	


# Functions that are called by inner scenes. i really need to learn if there is some better way of doing this
func clickCap_Computer_Game():
	called_To_Change = 0












func _on_left_button_mouse_entered() -> void:
	if (buttonInteract == false) && (inUserInterface == false) && (inLeft == false):
		#player.rotate(Vector3.UP, player.rotation.y + 90)
		#player.rotation.y = angle_difference(player.rotation.y, player.rotation.y + 90)
		interactionMade()
		camLocation = camLocation - 1
		#inLeft = true
		pass
	pass # Replace with function body.


func _on_right_button_mouse_entered() -> void:
	if (buttonInteract == false) && (inUserInterface == false) && (inRight == false):
		#player.rotation.y = angle_difference(player.rotation.y, player.rotation.y - 90)
		#player.rotate(Vector3.DOWN, player.rotation.y - 90)
		interactionMade()
		camLocation = camLocation + 1
		#if player.rotation.y < 90:
			#player.rotation_degrees = Vector3(0, player.rotation.y - 1, 0)
		#inRight = true
		pass
	pass # Replace with function body.


func _on_cam_move_timer_timeout() -> void:
	buttonInteract = false
	pass # Replace with function body.


func _on_up_button_mouse_entered() -> void:
	if (camLocation == 0 || camLocation == 10) && buttonInteract == false && computer.call("get_if_charging") == false:
			computerState = computerState * -1
			if computerState == -1:
				camLocation = 0
			interactionMade()


func _on_pulse_timer_timeout() -> void:
	pulsing = false
	
	pulse_Timer.stop()
	
	print("pulse finish")


func _on_pulse_count_timer_timeout() -> void:
	if pulseCount < 9:
		pulseCount += 1
	elif pulseCount >= 9:
		pulseCount = 0
		pulse_Count.stop()
	print(pulseCount)
	
