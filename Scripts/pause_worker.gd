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
		if Settings.linux == false:
			computer.normal_settings.visible = true
			computer.linux_settings.visible = false
			if get_tree().paused == true:
				
				computer.position = lerp(computer.position, computer_lerp_down_pos.position, delta * 2)
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				computer_pause_items.visible = true
				
				pass
			elif get_tree().paused == false:
				
				computer.position = lerp(computer.position, computer_lerp_up_pos.position, delta * 2)
				Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
				await get_tree().create_timer(0.3)
				computer_pause_items.visible = false
				
				pass
		elif Settings.linux == true:
			computer.normal_settings.visible = false
			computer.linux_settings.visible = true
			if get_tree().paused == true:
				
				computer.position = lerp(computer.position, computer_lerp_down_pos.position, delta * 2)
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				computer_pause_items.visible = true
				
				pass
			elif get_tree().paused == false:
				
				computer.position = lerp(computer.position, computer_lerp_up_pos.position, delta * 2)
				Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
				await get_tree().create_timer(0.3)
				computer_pause_items.visible = false
				
				pass
	elif Info.expedition_portion == 2: # Pause Menu for rest section where ya go into the guts of the ship
		if Settings.linux == false:
			if get_tree().paused == true:
				 
				game.cam.position #= lerp(game.cam.position, , delta * 2)
				
				pass
			elif get_tree().paused == false:
				
				game.cam.position #= lerp(game.cam.position, , delta * 2
				
				pass
	
	
	
	pass


func _on_underworks_timer_timeout() -> void:
	
	if underworks_transition_portion == 0:
		match underworks_timer_portion:
			0: # We have camera go up
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			1: # Then go down
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			2: # Then we have the camera do a little thingie slightly forward
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			3: # then slightly backward into place
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
	elif underworks_transition_portion == 1:
		match underworks_timer_portion:
			0:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			1:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			2:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
			3:
				underworks_timer.start(underworks_timer_time[underworks_timer_portion])
	# At the end of the loop we add one more thing
	underworks_timer_portion += 1
	
	pass # Replace with function body.
