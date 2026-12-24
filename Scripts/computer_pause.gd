extends Node3D



@onready var output_text = $"Pause Menu/Linux Settings/Middle Panel/Output Text"

var start_text : Array

var resume_text : Array
var settings_text : Array
var quit_to_menu_text : Array

var random_delay : float



# Scrollbar variables
@onready var settings_control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Control"
var settings_ctrl_node_distance = 0 # how far down the control with all settings is
var settings_ctrl_node_distance_max

	# Scrollbar variables
@onready var scroll_bar = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar"
@onready var scroll_button = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Scrollbar/Bar/Button"
var scroll_Button_Pressed = false
var scroll_button_distance = 0 # how far down the button cirlc thing on the scrollbar is
var scroll_button_distance_max
var button_scrolling = false # checks if we are using the little circle thingie or the scrollbar. true if so

	# Misc Variables
@onready var top_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Top"
@onready var bot_fade = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Fade Bot"
var fade_distance
var top_fade_mult
var bot_fade_mult

var scroll_step
var control_step


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	settings_ctrl_node_distance_max = settings_control.size.y
	scroll_button_distance_max = scroll_bar.size.y
	top_fade_mult = 0
	bot_fade_mult = 1
	
	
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
	
	output_text.append_text("Textra OS")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	random_delay = randf_range(0.1, 1.1)
	
	if button_scrolling == true:
		scroll_button.position.y = settings_control.get_global_mouse_position().y
	elif button_scrolling == false:
		if Input.is_action_pressed("Scroll Up"):
			
			scroll_button.position.y += 5
			
		elif Input.is_action_pressed("Scroll Down"):
			
			scroll_button.position.y -= 5
			
			
	scroll_button.position.y = clamp(scroll_button.position.y, 0, scroll_button_distance_max)
	
	# We check if the button is being used to scroll. if so we disregard input from scroll wheel
	# Else we check if they are scrolling up or down (AND IF IN AREA)
	# We shall add the step amount to the control and the button but those scroll at different rates
	# So we have 2 different variables, a ctrl step and a button step.
	# So when scrolling we step everytime the scroll happens?
	# Also we have a clamp that makes sure the button stays on the scroll wheel
	# We minus the y position of the control and add the y position of the scroll button
	# 
	
	
	
	pass


func _on_button_button_down() -> void:
	button_scrolling = true


func _on_button_button_up() -> void:
	button_scrolling = false


func _on_safezone_mouse_entered() -> void:
	pass # Replace with function body.


func _on_safezone_mouse_exited() -> void:
	pass # Replace with function body.
