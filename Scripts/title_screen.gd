extends Node3D

@onready var gradient = $"Transition Canvas/Transition/Gradient"
@onready var t_to_g = $"Transition Canvas/Transition/Title to Game Timer"
@onready var transition_Node = $"Transition Canvas/Transition"

@onready var Overlay = $"2D Overlay"
@onready var Elements_Control_Position = $"2D Overlay/Elements Control".position
@onready var cam2d_Offset = null
@onready var CRT_Filter = $"2D Overlay/CanvasLayer/CRT Filter Adjusred"
@onready var cursor_Filter = $"2D Overlay/Cursor Sprite Filter"
@onready var cursor_Norm = $"Cursor & Panel Canvas/Cursor Sprite Norm"
@onready var c_and_p_canvas = $"Cursor & Panel Canvas"

@onready var spotlight_For_Ship = $"Camera Pivot Point/Camera/SpotLight3D"
@onready var light_Pointer = $"Background Meshes/Ship/Light Pointer"

@onready var light_Source_Ship = $"Background Meshes/Ship/OmniLight3D2"
@onready var flashing_Light_Timer = $"Background Meshes/Ship/Flashing Timer"

@onready var ship = $"Background Meshes/Ship"

@onready var ani_Player = $"2D Overlay/CanvasLayer/AnimationPlayer"
# Settings Control Items
@onready var blur_Rect = $"Blur Canvas/Blur"
@onready var settings_Control = $"2D Overlay/CanvasLayer/Settings Panel"

@onready var gameplay_control = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Gameplay Control"
@onready var audio_control = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control"
@onready var misc_control = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Misc Control"
@onready var info_control = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Info Control"

@onready var close_Button = $"2D Overlay/CanvasLayer/Settings Panel/Close Settings Button"

# Audio Items
@onready var music_Player = $Music
@onready var master_vol_slider = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Master Slider"
@onready var master_vol_text := $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Master Slider/Master Text"
@onready var master_vol_reset_button = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Master Slider/Reset Volume"

@onready var music_vol_slider = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Music Slider"
@onready var music_vol_text := $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Music Slider/Music Text"
@onready var music_vol_reset_button = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/Music Slider/Reset Volume"

@onready var sfx_vol_slider = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/SFX Slider"
@onready var sfx_vol_text := $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/SFX Slider/SFX Text"
@onready var sfx_vol_reset_button = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/SFX Slider/Reset Volume"

@onready var voice_vol_slider = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/VO Slider"
@onready var voice_vol_text := $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/VO Slider/VO Text"
@onready var voice_vol_reset_button = $"2D Overlay/CanvasLayer/Settings Panel/Panel/Audio Control/Audio Settings/Panel/VO Slider/Reset Volume"

var center_Vision = Vector2(0,0)
var target_Vision = Vector2(0,0)
var screen_Size = DisplayServer.screen_get_size() #DisplayServer.screen_get_size()

var max_X_Value = null
var max_Y_Value = null


var cam_Offset: Vector2
var min_Offset = -200
var max_Offset = 200

var flash_Cycle_Ship = 0
var flash_Light_On = false
var flash_Ship_Power = null

var ship_Lerp_Position = null
var ship_Init_Position = null

var editingText = false
var masLevel : float
var musLevel : float
var sfxLevel : float

var settingsActive := false
var settingsUp
var settingsSelected
var settingsDown


# 0 = new player, 1 = played first night, 2 = last night, 3 = completion,
var titleScreenVersion = 0






var masterBus
var musicBus
var sfxBus
var voiceBus

var masBusIndex = AudioServer.get_bus_index("Master")
var musBusIndex = AudioServer.get_bus_index("Music")
var sfxBusIndex = AudioServer.get_bus_index("SFX")
var voiBusIndex = AudioServer.get_bus_index("Voice")




var transition = false

var clear = Color(1.0, 1.0, 1.0, 0.0)
var visNotClear = Color(1.0, 1.0, 1.0, 1.0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	center_Vision = Elements_Control_Position
	target_Vision = center_Vision
	CRT_Filter.visible = true
	blur_Rect.visible = true
	
	flash_Ship_Power = light_Source_Ship.light_energy
	
	ship_Init_Position = ship.position
	ship_Lerp_Position = ship.position
	
	#settings_Control.position = - settings_Control.size / 2
	
	settings_Control.visible = false
	close_Button.visible = true
	
	
	masterBus = AudioServer.get_bus_channels(AudioServer.get_bus_index("Master"))
	musicBus = AudioServer.get_bus_channels(AudioServer.get_bus_index("Music"))
	sfxBus = AudioServer.get_bus_channels(AudioServer.get_bus_index("SFX"))
	voiceBus = AudioServer.get_bus_channels(AudioServer.get_bus_index("Voice"))
	
	settings_Control.reparent(c_and_p_canvas)
	
	Overlay.visible = true
	
	transition_Node.position.y = 0.0
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#cam_Offset = (get_viewport().get_mouse_position() - Elements_Control_Position) * 0.5
	#cam_Offset.x = clamp(cam_Offset.x, min_Offset, max_Offset)
	#cam_Offset.y = clamp(cam_Offset.y, min_Offset, max_Offset)
	
	#camera.position = lerp(camera.position, originalPosition.position + cam_Offset, delta * 1)
	
	gradient.scale.y = screen_Size.y
	
	# will constantly point towards the show regardless of its position
	spotlight_For_Ship.look_at(light_Pointer.global_position)
	
	#Elements_Control_Position = lerp(center_Vision, target_Vision + get_viewport().get_mouse_position(), delta * 2)
	Elements_Control_Position = target_Vision + get_viewport().get_mouse_position()
	
	# should just idly move the ship so the title screen is less static
	ship.position = lerp(ship.position, ship_Lerp_Position, delta * 0.1)
	
	
	
	
	if settingsActive == true:
		Overlay.modulate = lerp(Overlay.modulate, clear, delta * 6)
		cursor_Filter.modulate = lerp(cursor_Filter.modulate, clear, delta * 6)
		cursor_Norm.modulate = lerp(cursor_Norm.modulate, visNotClear, delta * 6)
	if settingsActive == false:
		Overlay.modulate = lerp(Overlay.modulate, visNotClear, delta * 6)
		cursor_Filter.modulate = lerp(cursor_Filter.modulate, visNotClear, delta * 6)
		cursor_Norm.modulate = lerp(cursor_Norm.modulate, clear, delta * 6)
	
	
	if master_vol_text.is_editing() == true:
		master_vol_slider.value = float(master_vol_text.text)
	else:
		master_vol_text.text = str(master_vol_slider.value)
	
	if music_vol_text.is_editing() == true:
		music_vol_slider.value = float(music_vol_text.text)
	else:
		music_vol_text.text = str(music_vol_slider.value)
	
	if sfx_vol_text.is_editing() == true:
		sfx_vol_slider.value = float(sfx_vol_text.text)
	else:
		sfx_vol_text.text = str(sfx_vol_slider.value)
	
	if voice_vol_text.is_editing() == true:
		voice_vol_slider.value = float(voice_vol_text.text)
	else:
		voice_vol_text.text = str(voice_vol_slider.value)
	
	
	
	
	AudioServer.set_bus_volume_linear(masBusIndex, float(master_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(musBusIndex, float(music_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(sfxBusIndex, float(sfx_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(voiBusIndex, float(voice_vol_text.text) / 100.0)
	
	
	# i dont even know if this works
	#AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music")) * master_vol_slider.value)
	
	
	if transition == true:
		transition_Node.position.y = lerp(transition_Node.position.y, 1700.0, 0.05)
		music_Player.volume_linear = lerp(music_Player.volume_linear, 0.0, 0.05)
	
	
	pass


# Goal: Make it so that the camera pans depending on location of mouse


func _on_button_pressed() -> void:
	t_to_g.start()
	transition = true
	pass # Replace with function body.


func _on_test_timer_timeout() -> void:
	#print(get_viewport().get_mouse_position())
	#print(Elements_Control_Position)
	pass # Replace with function body.


func _on_flashing_timer_timeout() -> void:
	var num_Of_Flashes = randi_range(3, 8)
	
	if flash_Light_On == true:
		if flash_Cycle_Ship < num_Of_Flashes:
			if flash_Cycle_Ship % 2 == 0:
				light_Source_Ship.light_energy = flash_Ship_Power
			elif flash_Cycle_Ship % 2 ==1:
				light_Source_Ship.light_energy = 0
			flashing_Light_Timer.start(0.05)
			flash_Cycle_Ship += 1
		else:
			flash_Light_On = false
			flash_Cycle_Ship = 0
	elif flash_Light_On == false:
		light_Source_Ship.light_energy = flash_Ship_Power
		var lightTime = randi_range(3, 9)
		flash_Light_On = true
		flashing_Light_Timer.start(lightTime)
	#print("timer working")
	pass # Replace with function body.


func _on_ship_lerp_pos_change_timeout() -> void:
	var sLP_x = ship_Init_Position.x + randf_range(-2.0, 2.0)
	var sLP_y = ship_Init_Position.y + randf_range(-1.0, 1.0)
	var sLP_z = ship_Init_Position.z + randf_range(-1.0, 1.0)
	ship_Lerp_Position = Vector3(sLP_x, sLP_y, sLP_z)
	print(ship_Lerp_Position)
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	
	settingsActive = true
	settings_Control.visible = true
	ani_Player.play("blur")
	


func _on_close_settings_button_pressed() -> void:
	
	settingsActive = false
	settings_Control.visible = false
	ani_Player.play_backwards("blur")
	


func _on_gameplay_settings_pressed() -> void:
	
	gameplay_control.visible = true
	audio_control.visible = false
	misc_control.visible = false
	info_control.visible = false
	


func _on_audio_settings_pressed() -> void:
	
	gameplay_control.visible = false
	audio_control.visible = true
	misc_control.visible = false
	info_control.visible = false
	


func _on_misc_settings_pressed() -> void:
	
	gameplay_control.visible = false
	audio_control.visible = false
	misc_control.visible = true
	info_control.visible = false
	



func _on_info_panel_pressed() -> void:
	print("nah aint got no info")
	gameplay_control.visible = false
	audio_control.visible = false
	misc_control.visible = false
	info_control.visible = true
	


func _on_title_to_game_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
	pass # Replace with function body.


func subtitles_toggle() -> void:
	pass # Replace with function body.
