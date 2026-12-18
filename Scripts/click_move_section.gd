extends Node3D

# Tutorial Items
@onready var cam_lerp_trans = $"Tutorial Items/Tut Camera Lerp"
@onready var camera = $"Tutorial Items/Tut Cam"


var mouse_in = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Camera lerping functionality
	camera.global_transform = lerp(camera.global_transform, cam_lerp_trans.global_transform, delta * 4)
	
	if mouse_in == true:
		if Input.is_action_just_pressed("Left Click"):
			
			pass
		pass
	
	pass


# Custom Functions
func interaction():
	
	print("Interacting")
	pass



func _on_door_area_mouse_entered() -> void:
	
	
	
	pass # Replace with function body.


func _on_door_area_mouse_exited() -> void:
	
	
	
	pass # Replace with function body.


func _on_interact_timer_timeout() -> void:
	pass # Replace with function body.
