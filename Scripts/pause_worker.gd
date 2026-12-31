extends Node


@onready var game = $".."

# Used to pause in sit and survive section
@onready var computer_pause_items = $"Computer Items"
@onready var computer = $"Computer Items/Computer Pause"
@onready var computer_lerp_down_pos = $"Computer Items/Computer Down Pos"
@onready var computer_lerp_up_pos = $"Computer Items/Computer Up Pos"

# Used to pause in walk around section
@onready var underworks_pause_items = $"Underworks Items"
@onready var underworks_screen_one 
@onready var underworks_screen_two 
@onready var underworks_mesh 
@onready var underworks_camera 
@onready var underworks_gradient = $"Underworks Items/Floor/Gradient"
@onready var floor_marker = $"Underworks Items/Floor"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	computer_pause_items.visible = false
	
	underworks_gradient.visible = false
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("Esc"):
		
		get_tree().paused = !get_tree().paused
		
		pass
	
	
	if Info.expedition_portion == 0 || Info.expedition_portion == 1:
		# When paused, we shall lerp this computer downwards
		# Else we lerp it upwards and after a bit we turn it off
		if get_tree().paused == true:
			
			computer.position = lerp(computer.position, computer_lerp_down_pos.position, delta * 2)
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			computer_pause_items.visible = true
			
		elif get_tree().paused == false:
			
			computer.position = lerp(computer.position, computer_lerp_up_pos.position, delta * 2)
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
			
	elif Info.expedition_portion == 2:
		
		if get_tree().paused == true:
			
			game.cam.position #= lerp(game.cam.position, , delta * 2)
			
			
			pass
		elif get_tree().paused == false:
			
			game.cam.position #= lerp(game.cam.position, , delta * 2
			
			pass
		
		pass
	
	
	
	pass
