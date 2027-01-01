extends Node3D

@onready var game := $".."

@onready var mesh := $"Sea Angel Mesh"
@onready var active_position := $"Active Position"
@onready var inactive_position := $"Inactive Position"

@onready var animations := $"Sea Angel Animations"

@onready var spawn_timer := $"Sea Angel Timers/Sea Angel Spawn"
var spawn_time
@onready var kill_timer := $"Sea Angel Timers/Sea Angel Kill"
var kill_time
@onready var disappear_timer := $"Sea Angel Timers/Sea Angel Disappear"
# Disappear time is built into the timer

@onready var jumpscare_timer := $"Sea Angel Timers/Sea Angel Jumpscare"

@onready var jumpscare_normal := $JumpscareSoundNormal
@onready var jumpscare_fun := $JumpscareSoundFun
@onready var audio_cue := $AudioCue

var active = false
var activity_level = [0,0]
var portion


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	# So I want the activity level to have 2 parts, 1 for the first half and another for second half
	# So we can start each night with the activity level premade
	# We just need to reopen the game scene each time? 
	# At the end of every night we shall fade transition and end the night ig
	# So we can just read what the expedition number is and determin activity level on that.
	
	portion = Info.expedition_portion
	
	match Info.expedition:
		0: # Test Values for Testing. duh
			activity_level[0] = 50
			activity_level[1] = 100
		1: # Inactive as its just tutorial. 
			activity_level[0] = 0
			activity_level[1] = 0
		2:
			activity_level[0] = 8
			activity_level[1] = 15
		3:
			activity_level[0] = 20
			activity_level[1] = 40
		4:
			activity_level[0] = 65
			activity_level[1] = 65
		5: 
			# Activity level is lower due to boss fight
			activity_level[0] = 20
			activity_level[1] = 25
	
	
	spawn_timer.one_shot = false
	
	kill_timer.autostart = false
	
	disappear_timer.autostart = false
	
	if game.tut == false:
		spawn_timer.start()
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#print(mesh.position)
	
	pass


func revealed():
	
	# We Start the Disappear timer which will mvoe em away before next flash
	disappear_timer.start()
	kill_timer.stop()
	# We shall have the animation and pulse mesh play out
	
	pass



func _on_sea_angel_spawn_timeout() -> void:
	
	# We get a random variable. if its less than the activity level we spawn the sea angel
	# Our activity level determines the percent chance that sea angel is active
	var random = randi_range(1, 100)
	if random >= activity_level[portion]:
		print("Nothing")
	elif random < activity_level[portion] && active == false:
		print("Active")
		
		mesh.global_position = active_position.global_position
		print(mesh.global_position)
		# When putting it in the global position it disapears but its visible so the position is the issue
		# The mesh is visible
		# When printing it seems that the position is in the inactive position
		# But that odesnt make sense i have one shot and it should only be called once
		# 
		
		var rand_num = randi_range(1,10)
		match rand_num: # this is for randomized position and that will also trigger the pulse light as well
			1:
				pass
			2:
				pass
			3:
				pass
			4:
				pass
			5:
				pass
			6:
				pass
			7:
				pass
			8:
				pass
			9:
				pass
			10:
				pass
		
		active = true
		audio_cue.play()
		spawn_timer.stop()
		kill_timer.start()
	
	print("Sea Angel Tried Spawning")
	
	pass # Replace with function body.


func _on_sea_angel_kill_timeout() -> void:
	
	# Play jumpscare, list status as dead in game, then after a bit change scene to whatever
	if Settings.disable_jumpscares == true:
		# We Change Scene
		get_tree().change_scene_to_file("res://Scenes/game_over_normal.tscn")
	else:
		# Jumpscare Animation
		#animations.play()
		match Settings.jumpscare_sounds:
			0:
				jumpscare_normal.volume_linear = 1
				jumpscare_normal.play()
			1:
				jumpscare_normal.volume_linear = 0.4
				jumpscare_normal.play()
			2:
				jumpscare_fun.play()
		
		jumpscare_timer.start()
		
		
	
	# We want death sceen to appear. perhaps we could also do like doors style death
	# Options:
		# Doors/Pressure/Grace
		# Deadseat instant glitch and reset
		# Frickbears 3 character head in red on black bg with voiceline and text + options
	print("Do you feel envy? perhaps wraith against those who have wrong you? Dont worry. Enjoy the angel's embrace")
	
	pass # Replace with function body.


func _on_sea_angel_disappear_timeout() -> void:
	
	# We put it back and mark it as not active and restart the spawn timer
	mesh.global_position = inactive_position.global_position
	# Where issue?
	active = false
	spawn_timer.start()
	print("Sea Angel Gone")
	
	pass # Replace with function body.


func _on_sea_angel_jumpscare_timeout() -> void:
	
	get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
	
	pass # Replace with function body.
