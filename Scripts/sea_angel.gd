extends Node3D

@onready var game = $".."

@onready var mesh = $"Sea Angel Mesh"
@onready var active_position = $"Inactive Position"
@onready var inactive_position = $"Inactive Position"

@onready var spawn_timer = $"Sea Angel Timers/Sea Angel Spawn"
@onready var kill_timer = $"Sea Angel Timers/Sea Angel Kill"
@onready var disappear_timer = $"Sea Angel Timers/Sea Angel Disappear"

@onready var audio_cue = $AudioCue

var activity_level = [0,0]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	# So I want the activity level to have 2 parts, 1 for the first half and another for second half
	# So we can start each night with the activity level premade
	# We just need to reopen the game scene each time? 
	# At the end of every night we shall fade transition and end the night ig
	# So we can just read what the expedition number is and determin activity level on that.
	
	match Info.expedition:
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
			# Activity level is 0 because boss fight
			activity_level[0] = 0
			activity_level[1] = 0
	
	spawn_timer.one_shot = false
	spawn_timer.start()
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass


func _on_sea_angel_spawn_timeout() -> void:
	
	var random = randi_range(1, 100)
	if random >= activity_level:
		print("Nothing")
		
	elif random < activity_level:
		print("Active")
		
	
	pass # Replace with function body.
