extends Node3D

# Maybe we can have it so that this script is tutorial only then switch it later for custom script each night?\
# we can use the attach script function when we do need to do stuff
# so we can fudge up this script as much as i want
# lets go freaking wild baby!!!!!!

# Game Items
@onready var game = $".."

# Tutorial Items
@onready var cam_base_pos = $"Tutorial Items/Tut Camera Lerp"
@onready var camera = $"Tutorial Items/Tut Cam"
@onready var animation = $"Tutorial Items/tut animation"
@onready var door_area_cam_lerp = $"Tutorial Items/Door Area tut/Marker3D"


var mouse_in = false
var can_interact := true
var current_object = null
var at_door = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	print(find_child("Door Area"))
	print(door_area_cam_lerp.global_position)
	print(cam_base_pos.global_position)
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Camera lerping functionality
	if at_door == false:
		camera.global_transform = lerp(camera.global_transform, cam_base_pos.global_transform, delta * 4)
	
	if mouse_in == true:
		if Input.is_action_just_pressed("Left Click"):
			
			interaction()
			
		
	
	pass


# Custom Functions
func interaction():
	can_interact = false
	print("Interacting")
	#game.doorClose = false
	# 



func _on_door_area_mouse_entered() -> void:
	
	mouse_in = true
	
	pass # Replace with function body.


func _on_door_area_mouse_exited() -> void:
	
	mouse_in = false
	
	pass # Replace with function body.


func _on_interact_timer_timeout() -> void:
	
	
	
	pass # Replace with function body.
