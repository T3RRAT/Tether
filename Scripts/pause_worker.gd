extends Node


@onready var game = $".."

# Used to pause in sit and survive section
@onready var computer_pause_items = $"Computer Items"
@onready var computer = $"Computer Items/Computer Pause"
@onready var computer_lerp_down_pos = $"Computer Items/Computer Down Pos"
@onready var computer_lerp_up_pos = $"Computer Items/Computer Up Pos"

# Used to pause in walk around section
@onready var underworks_pause_items = $"Underworks Items"
@onready var underworks_screen_one # This is the buttons
@onready var underworks_screen_two # This is the pop ups and expanded ui
@onready var underworks_mesh 
@onready var underworks_camera # We set to active and also
@onready var underworks_gradient_ship = $"Underworks Items/Floor/Gradient"
@onready var underworks_gradient_2d = $"Underworks Items/CanvasLayer/Gradient"
@onready var floor_marker = $"Underworks Items/Floor"
@onready var underworks_timer = $"Underworks Items/Underworks Timer"

var underworks_transition_portion = 0
var underworks_timer_portion = 0
var underworks_timer_time

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	computer_pause_items.visible = false
	
	underworks_gradient_ship.visible = false
	
	
	underworks_timer.one_shot = true
	underworks_timer_time = [
		0.25,
		1,
		1,
		0.2
	]
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("Esc"):
		
		get_tree().paused = !get_tree().paused
		
		pass
	
	
	if Info.expedition_portion == 0 || Info.expedition_portion == 1: # Pause Menu for "norm" section. in computer
		# When paused, we shall lerp this computer downwards
		# Else we lerp it upwards and after a bit we turn it off
		if get_tree().paused == true:
			
			computer.position = lerp(computer.position, computer_lerp_down_pos.position, delta * 2)
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			computer_pause_items.visible = true
			
		elif get_tree().paused == false:
			
			computer.position = lerp(computer.position, computer_lerp_up_pos.position, delta * 2)
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
			
	elif Info.expedition_portion == 2: # Pause Menu for rest section where ya go into the guts of the ship
		
		if get_tree().paused == true:
			 
			game.cam.position #= lerp(game.cam.position, , delta * 2)
			
			pass
		elif get_tree().paused == false:
			
			game.cam.position #= lerp(game.cam.position, , delta * 2
			
			pass
		
		pass
	
	
	
	pass


func _on_underworks_timer_timeout() -> void:
	
	if underworks_transition_portion == 0:
		match underworks_timer_portion:
			0:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			1:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			2:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			3:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
	elif underworks_transition_portion == 1:
		match underworks_transition_portion:
			0:
				pass
			1:
				pass
			2:
				pass
			3:
				pass
	# At the end of the loop we add one more thing
	underworks_timer_portion += 1
	
	pass # Replace with function body.
