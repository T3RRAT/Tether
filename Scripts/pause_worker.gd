extends Node

@onready var pause_items = $"Pause Items"
@onready var computer = $"Pause Items/Computer Pause"
@onready var computer_lerp_down_pos = $"Pause Items/Computer Down Pos"
@onready var computer_lerp_up_pos = $"Pause Items/Computer Up Pos"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_items.visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("Esc"):
		
		get_tree().paused = !get_tree().paused
		
		pass
	
	
	# When paused, we shall lerp this computer downwards
	# Else we lerp it upwards and after a bit we turn it off
	
	if get_tree().paused == true:
		
		computer.position = lerp(computer.position, computer_lerp_down_pos.position, delta * 2)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		pause_items.visible = true
		
		pass
	elif get_tree().paused == false:
		
		computer.position = lerp(computer.position, computer_lerp_up_pos.position, delta * 2)
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
		
		pass
	
	
	
	
	
	pass
