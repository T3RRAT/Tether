extends Node2D

@onready var cursor = $"Cursor Sprite"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	if Settings.disable_custom_crosshair == true:
		if Settings.lock_mouse_in_window == true:
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED
		elif Settings.lock_mouse_in_window == false:
			Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
	elif Settings.disable_custom_crosshair == false:
		if Settings.lock_mouse_in_window == true:
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
		if Settings.lock_mouse_in_window == false:
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Basically if any settings are changed we can check here. im sure there is a better way but this works
	if Settings.disable_custom_crosshair == true:
		if Settings.lock_mouse_in_window == true:
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED
		elif Settings.lock_mouse_in_window == false:
			Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
	elif Settings.disable_custom_crosshair == false:
		if Settings.lock_mouse_in_window == true:
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
		if Settings.lock_mouse_in_window == false:
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	cursor.global_position = get_global_mouse_position()
	
	pass
