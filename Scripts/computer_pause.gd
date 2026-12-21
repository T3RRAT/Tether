extends Node3D



# Plan: 
	# the idea is simple
	# When game is paused, this node shall be inside of a node that is always running
	# we flip this thing down and this has the menu stuff ig?
	# Commands are
		# Resume
		# Settings
		# Back to Main Menu
	# We shall have the like, linus commands?
	# Linux. not linus
	# search how linux commands are formatted
	# or learn fomr gtfo
	# we shall use a line edit note and check what is in it when enter is pressed
	# 
	# when resuming the game will unpause and the computer will lerp back up and turn off visibility
	# maybe we could have a secret command later on for funsies
	# 

@onready var output_text = $"Pause Menu/Linux Settings/Middle Panel/Output Text"

var start_text : Array

var resume_text : Array
var settings_text : Array
var quit_to_menu_text : Array

var random_delay : float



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
