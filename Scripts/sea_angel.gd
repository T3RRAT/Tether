extends Node3D

@onready var game = $".."

@onready var mesh = $"Sea Angel Mesh"
@onready var active_position = $"Inactive Position"
@onready var inactive_position = $"Inactive Position"

@onready var spawn_timer = $"Sea Angel Timers/Sea Angel Spawn"
@onready var kill_timer = $"Sea Angel Timers/Sea Angel Kill"
@onready var disappear_timer = $"Sea Angel Timers/Sea Angel Disappear"

@onready var audio_cue = $AudioCue

var active = false
var level = 0
var activity_level = [0,0]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	level = Info.expedition
	
	activity_level[0]
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass


func _on_sea_angel_spawn_timeout() -> void:
	
	
	
	pass # Replace with function body.
