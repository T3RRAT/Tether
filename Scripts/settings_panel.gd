extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Gameplay Setting Buttons
func jumpscare_toggle() -> void:
	Settings.disable_jumpscares = !Settings.disable_jumpscares
func cursor_toggle() -> void:
	Settings.disable_custom_crosshair = !Settings.disable_custom_crosshair
func reduced_motion_toggle() -> void:
	Settings.reduced_motion = !Settings.reduced_motion
func reduced_flashing_toggle() -> void:
	Settings.reduced_flashing = !Settings.reduced_flashing
func mouse_movements_toggle() -> void:
	Settings.enable_mouse_movements = !Settings.enable_mouse_movements
func lock_mouse_toggle() -> void:
	Settings.lock_mouse_in_window = !Settings.lock_mouse_in_window
func skip_intro_toggle() -> void:
	Settings.skip_intro = !Settings.skip_intro

# Audio Settings Buttons
func subtitles_toggle() -> void:
	Settings.subtitles = !Settings.subtitles


func linux_toggle() -> void:
	pass # Replace with function body.
