extends Node3D


@onready var pause_menu = $"Pause Menu"
@onready var output_text = $"Pause Menu/Linux Settings/Middle Panel/Output Text"

var start_text : Array

var resume_text : Array
var settings_text : Array
var quit_to_menu_text : Array

var random_delay : float

var of = Vector2(0.0,0.0)



# Scrollbar variables
var initial_settings_ctrl_pos
@onready var safe_zone_control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone"
@onready var settings_control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Control"
var settings_ctrl_node_distance = 0 # how far down the control with all settings is
var settings_ctrl_node_distance_max

	# Scrollbar variables
@onready var scroll_bar = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar"
var initial_scroll_button_pos
@onready var scroll_button = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar/Scroll Button"
var scroll_Button_Pressed = false
var scroll_button_distance = 0 # how far down the button cirlc thing on the scrollbar is
var scroll_button_distance_max
var button_scrolling = false # checks if we are using the little circle thingie or the scrollbar. true if so

var in_scrollable_region = false

	# Misc Variables
@onready var top_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Top"
@onready var bot_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Bot"
var fade_distance = 200
var top_fade_mult
var bot_fade_mult

var scroll_step
var control_step


var cis = Color(1,1,1,1)
var trans = Color(1,1,1,0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# inital positions for these nodes used later
	initial_settings_ctrl_pos = settings_control.position
	initial_scroll_button_pos = scroll_button.position
	
	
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
	
	print(in_scrollable_region)
	
	# Generates a random number. this will be used in linux when loading commands
	random_delay = randf_range(0.1, 1.1)
	
	if button_scrolling == true:
		scroll_button.position.y = settings_control.get_global_mouse_position().y - of.y
		settings_control.position.y = initial_settings_ctrl_pos.y - (scroll_button.position.y * control_step)
		# seems to be working but this is where the problem lies
		# the first part of the code works but the second part is questionable
		# So what is the issue?
		# I added the init which fixed the start but the end having the same issue
		# So that means the steps are larger than needed and the clamp is wrong
		# 
	elif button_scrolling == false:
		if Input.is_action_pressed("Scroll Up") && in_scrollable_region == true:
			# This will make the settings control go up by adding a step for every 
			settings_control.position.y -= control_step
			print("Scrolling up")
			
		elif Input.is_action_pressed("Scroll Down") && in_scrollable_region == true:
			# This will make the settings control go down hopefully
			settings_control.position.y += control_step
			print("Scrolling down")
			
		# We have the button control also move based on how many steps the settings control is
		# We do that by dividing the settings control position by the step size to get how many steps
		scroll_button.position.y = (settings_control.position.y - initial_settings_ctrl_pos.y) / -control_step
		# Problem here:
		# scroll button auto goes back to like 0.
		# FIXExD IT HAHAHAHAHAH
		# Basically i just had to add the negative initial settings position to the settings position
		# hahahaha i love sleep so much
		
	
	scroll_button.position.y = clamp(scroll_button.position.y, 0, scroll_button_distance_max)
	settings_control.position.y = clamp(settings_control.position.y, -settings_control.size.y - initial_settings_ctrl_pos.y, initial_settings_ctrl_pos.y)
	# I think the problem lies here maybe the clamp is not working as intended.
	# perhaps maybe i did it wrong? maybe the set up was weird
	# Walkin through this, I have the settings position. I then clamp that value
	# To ensure that its between the max size (so it doesnt scroll offscreen)
	# and its initial position (so it doesnt scroll above its inital pos which is top of gameplay settings)
	# So i dont think its the clamp thats causing problems
	# So its not the clamp. It has to be inside of the actuall button scrolling code
	# Im back to say the clamp is problems
	# So the clamp is overshooting should be an easy fixt its just the init position!!! OMG IM a geninuas
	
	
	# We check if the button scrolling is happening
	# If not, we shall check if we have scroll input
		# While scrolling we shall add a step to the ctrl node's y position
		# And we have the scroll button position update
		# the position of the button shall be updated using steps?
	# We also shall multiply the modulate from being cis or smthing
	# Depending on how many steps have passed, or how many steps are remaining then we can fade it?
	# or maybe we go by y position of the thing?
	# so if we reach a certain threshold we can fade the thing
	# same thing goes for the bottom fade as well
	# we shall find how much is remaining
	# based on how large the position is away the control setting from the max distance
	# we shall multiply the a number based on that to the modulate
	# larger difference shall reduce so it will eventually turn the modulate to 0
	# we can apply that knowledge to the top bar as well
	# bot code would be
		# settings_ctrl_node_distance_max - settings_control.position.y = some positive number (x)
			# What is this positive number?
				# We have settings max minus the settings control pos
				# actually no dont we just need to use the settings control position?
				# because its going to be the exact position offset needed to like
			# this positive number will ensure that scroll wont scroll past the thing
		# 
	
	
	
	
	
	
	# If settings control is above the top thing
	if settings_control.position.y < 200:
		top_fade.modulate.a = cis.a
	else:
		top_fade.modulate.a = cis.a
	
	# If settings control is below the bot thing
	if settings_control.position.y > 200:
		bot_fade.modulate.a = cis.a
	else:
		bot_fade.modulate.a = cis.a
		# We basically multiply 
	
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
