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
	
	
	
	pass


func _on_button_button_down() -> void:
	pass # Replace with function body.


func _on_button_button_up() -> void:
	pass # Replace with function body.
