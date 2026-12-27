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
		scroll_button.position.y = settings_control.get_global_mouse_position().y - of.y
		#settings_control.position.y = initial_settings_ctrl_pos.y - (scroll_button.position.y * control_step)
		settings_ctrl_lerp_pos.y = initial_settings_ctrl_pos.y - (scroll_button.position.y * control_step)
		settings_control.position.y = lerp(settings_control.position.y, settings_ctrl_lerp_pos.y, delta * 5)
		# seems to be working but this is where the problem lies
		# the first part of the code works but the second part is questionable
		# So what is the issue?
		# I added the init which fixed the start but the end having the same issue
		# So that means the steps are larger than needed and the clamp is wrong
	elif button_scrolling == false:
		
		# We have the button control also move based on how many steps the settings control is
		# We do that by dividing the settings control position by the step size to get how many steps
		settings_control.position.y = lerp(settings_control.position.y, settings_ctrl_lerp_pos.y, delta * 5)
		scroll_button.position.y = (settings_control.position.y - initial_settings_ctrl_pos.y) / -control_step
		# There are issues here but. uggh
		# When released it drags behind? sihaiga ighaig
		# so maybe i have a lerp for that one as well
		# We can check so that when we are using button scroll we lerp?
		# else we just use the settings control
	
	scroll_button.position.y = clamp(scroll_button.position.y, 0, scroll_button_distance_max)
	settings_control.position.y = clamp(settings_control.position.y, -settings_control.size.y - initial_settings_ctrl_pos.y, initial_settings_ctrl_pos.y)
	
	
	
	
	
	
	# We need the mult. So to do that we start with the settings control position
	# We subtract the initial position so we get 0. 
	# We then divide by out inital settings position
	# (We huck a negative sign because intial pos is negative)
	# We will also put this into a clamp function so that the value is never negative and is or below 1
	# Its not working
	# It is completely transparent right now so uh.
	# fixed by adding a negative at the end but it gets too dark now
	# 										Will Equal 0							divide by - pos so
	top_fade_mult = -(settings_control.position.y - initial_settings_ctrl_pos.y) / -initial_settings_ctrl_pos.y
	bot_fade_mult = (settings_control.position.y + (settings_ctrl_node_distance_max - initial_settings_ctrl_pos.y)) / -initial_settings_ctrl_pos.y
	
	top_fade_mult = clamp(top_fade_mult, 0, 1)
	bot_fade_mult = clamp(bot_fade_mult, 0, 1)
	
	top_fade.modulate = Color(1,1,1, 1 * top_fade_mult)
	bot_fade.modulate = Color(1,1,1, 1 * bot_fade_mult)
	
	print(bot_fade_mult)
	
	# Issues here
	# Seems the clamp isnt doing all too much as its getting darker then expected
	# the clamp isnt working ig. OMG HOW AM I THIS STUPID
	# I could have either clamped the top fade mult inside of the thing or what im doing now
	# clamping the value itself before using it
	
	
	
	pass



func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if (event as InputEventMouseButton).button_index == MOUSE_BUTTON_WHEEL_UP:
			
			#settings_control.position.y -= control_step * 10
			settings_ctrl_lerp_pos.y -= control_step * 10
			print("UP UP UP THIS IS OUR MOMENT, KOREAN KOREAN KOREAN, GONNA BE GONNA BE GOLDEN")
			
		if (event as InputEventMouseButton).button_index == MOUSE_BUTTON_WHEEL_DOWN:
			
			#settings_control.position.y += control_step * 10
			settings_ctrl_lerp_pos.y += control_step * 10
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
