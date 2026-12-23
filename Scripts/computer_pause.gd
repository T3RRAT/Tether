extends Node3D



@onready var output_text = $"Pause Menu/Linux Settings/Middle Panel/Output Text"

var start_text : Array

var resume_text : Array
var settings_text : Array
var quit_to_menu_text : Array

var random_delay : float


# Settings Stuff


# Linux Stuff
var linux = false

# Scrollbar variables
@onready var control = $"Pause Menu/Normal Settings/Panel/Settings/Safezone/Clip Mask/Control"
var scroll_Button_Pressed = false
var scroll_Button_Distance
var scroll




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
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
