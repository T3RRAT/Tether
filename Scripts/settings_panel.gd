extends Control

# Gameplay Settings

# Audio Settings
var jumpscare_sounds_dropdown_active = false

var jumpscare_panel_label
var jumpscare_panel_label_arrow

var panel_normal
var button_normal
var normal_lerp_pos
var panel_quiet
var button_quiet
var quiet_lerp_pos
var panel_fun
var button_fun
var fun_lerp_pos

var master_bus_index = AudioServer.get_bus_index("Master")
var master_bus
var master_vol_slider
var master_vol_text
var master_vol_reset

var music_bus_index = AudioServer.get_bus_index("Music")
var music_bus
var music_vol_slider
var music_vol_text
var music_vol_reset

var sfx_bus_index = AudioServer.get_bus_index("SFX")
var sfx_bus
var sfx_vol_slider
var sfx_vol_text
var sfx_vol_reset

var voice_bus_index = AudioServer.get_bus_index("Voice")
var voice_bus
var voice_vol_slider
var voice_vol_text
var voice_vol_reset




# Misc Settings
var pun_label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	master_vol_slider = find_child("Master Slider")
	master_vol_text = find_child("Master Text")
	master_vol_reset = find_child("Master Slider").find_child("Reset Volume")
	
	music_vol_slider = find_child("Music Slider")
	music_vol_text = find_child("Music Text")
	music_vol_reset = find_child("Music Slider").find_child("Reset Volume")
	
	sfx_vol_slider = find_child("SFX Slider")
	sfx_vol_text = find_child("SFX Text")
	sfx_vol_reset = find_child("SFX Slider").find_child("Reset Volume")
	
	voice_vol_slider = find_child("VO Slider")
	voice_vol_text = find_child("VO Text")
	voice_vol_reset = find_child("VO Slider").find_child("Reset Volume")
	
	
	master_bus = AudioServer.get_bus_channels(master_bus_index)
	music_bus = AudioServer.get_bus_channels(music_bus_index)
	sfx_bus = AudioServer.get_bus_channels(sfx_bus_index)
	voice_bus = AudioServer.get_bus_channels(voice_bus_index)
	
	
	jumpscare_panel_label = find_child("Jumpscare Sounds").find_child("Panel").find_child("Panel Label")
	jumpscare_panel_label_arrow = find_child("Jumpscare Sounds").find_child("Label")
	
	panel_normal = find_child("Normal")
	button_normal = find_child("Normal").find_child("Button")
	
	panel_quiet = find_child("Quiet")
	button_quiet = find_child("Quiet").find_child("Button")
	
	panel_fun = find_child("Fun")
	button_fun = find_child("Fun").find_child("Button")
	
	normal_lerp_pos = panel_normal.position
	quiet_lerp_pos = panel_quiet.position
	fun_lerp_pos = panel_fun.position
	
	pun_label = find_child("Pun Button").find_child("Label")
	
	pass # Replace with function body.


var trans = Color(1,1,1,0)
var cis = Color(1,1,1,1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Audio Settings
	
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
	
	
	
	
	AudioServer.set_bus_volume_linear(master_bus_index, float(master_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(music_bus_index, float(music_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(sfx_bus_index, float(sfx_vol_text.text) / 100.0)
	AudioServer.set_bus_volume_linear(voice_bus_index, float(voice_vol_text.text) / 100.0)
	
	
	
	
	
	if jumpscare_sounds_dropdown_active == true:
		
		jumpscare_panel_label_arrow.rotation = lerp(jumpscare_panel_label_arrow.rotation, deg_to_rad(180), delta * 6)
		
		panel_normal.position = lerp(panel_normal.position, normal_lerp_pos, delta * 5)
		panel_quiet.position = lerp(panel_quiet.position, quiet_lerp_pos, delta * 4)
		panel_fun.position = lerp(panel_fun.position, fun_lerp_pos, delta * 3)
		
		panel_normal.modulate = lerp(panel_normal.modulate, cis, delta * 2)
		panel_quiet.modulate = lerp(panel_quiet.modulate, cis, delta * 2)
		panel_fun.modulate = lerp(panel_fun.modulate, cis, delta * 2)
		
		button_normal.mouse_filter = MOUSE_FILTER_STOP
		button_quiet.mouse_filter = MOUSE_FILTER_STOP
		button_fun.mouse_filter = MOUSE_FILTER_STOP
		
		button_normal.disabled = false
		button_quiet.disabled = false
		button_fun.disabled = false
	else:
		
		jumpscare_panel_label_arrow.rotation = lerp(jumpscare_panel_label_arrow.rotation, deg_to_rad(0), delta * 6)
		
		panel_normal.position = lerp(panel_normal.position, Vector2(0,0), delta * 3)
		panel_quiet.position = lerp(panel_quiet.position, Vector2(0,0), delta * 4)
		panel_fun.position = lerp(panel_fun.position, Vector2(0,0), delta * 5)
		
		panel_normal.modulate = lerp(panel_normal.modulate, trans, delta * 5)
		panel_quiet.modulate = lerp(panel_quiet.modulate, trans, delta * 5)
		panel_fun.modulate = lerp(panel_fun.modulate, trans, delta * 5)
		
		button_normal.mouse_filter = MOUSE_FILTER_IGNORE
		button_quiet.mouse_filter = MOUSE_FILTER_IGNORE
		button_fun.mouse_filter = MOUSE_FILTER_IGNORE
		
		button_normal.disabled = true
		button_quiet.disabled = true
		button_fun.disabled = true
	
	if Settings.disable_jumpscares == true:
		find_child("Jumpscare").find_child("CheckMark").visible = true
	elif Settings.disable_jumpscares == false:
		find_child("Jumpscare").find_child("CheckMark").visible = false
	
	if Settings.disable_custom_crosshair == true:
		find_child("Custom Cursor").find_child("CheckMark").visible = true
	elif Settings.disable_custom_crosshair == false:
		find_child("Custom Cursor").find_child("CheckMark").visible = false
	
	if Settings.reduced_motion == true:
		find_child("Reduced Motion").find_child("CheckMark").visible = true
	elif Settings.reduced_motion == false:
		find_child("Reduced Motion").find_child("CheckMark").visible = false
	
	if Settings.reduced_flashing == true:
		find_child("Reduced Flashing").find_child("CheckMark").visible = true
	elif Settings.reduced_flashing == false:
		find_child("Reduced Flashing").find_child("CheckMark").visible = false
	
	if Settings.enable_mouse_movements == true:
		find_child("Mouse Movements").find_child("CheckMark").visible = true
	elif Settings.enable_mouse_movements == false:
		find_child("Mouse Movements").find_child("CheckMark").visible = false
	
	if Settings.lock_mouse_in_window == true:
		find_child("Lock Mouse").find_child("CheckMark").visible = true
	elif Settings.lock_mouse_in_window == false:
		find_child("Lock Mouse").find_child("CheckMark").visible = false
	
	if Settings.skip_intro == true:
		find_child("Skip Intro").find_child("CheckMark").visible = true
	elif Settings.skip_intro == false:
		find_child("Skip Intro").find_child("CheckMark").visible = false
	
	if Settings.subtitles == true:
		find_child("Subtitles").find_child("CheckMark").visible = true
	elif Settings.subtitles == false:
		find_child("Subtitles").find_child("CheckMark").visible = false
	
	if Settings.linux == true:
		find_child("Linux").find_child("CheckMark").visible = true
	if Settings.linux == false:
		find_child("Linux").find_child("CheckMark").visible = false
	
	if Settings.enable_visual_indicators == true:
		find_child("Visual Indicators").find_child("CheckMark").visible = true
	elif Settings.enable_visual_indicators == false:
		find_child("Visual Indicators").find_child("CheckMark").visible = false
	
	if Settings.bass_mode == true:
		find_child("Bass").find_child("CheckMark").visible = true
	elif Settings.bass_mode == false:
		find_child("Bass").find_child("CheckMark").visible = false
	
	if Settings.car_mode == true:
		find_child("Car").find_child("CheckMark").visible = true
	elif Settings.car_mode == false:
		find_child("Car").find_child("CheckMark").visible = false
	
	if Settings.disco_mode == true:
		find_child("Disco").find_child("CheckMark").visible = true
	elif Settings.disco_mode == false:
		find_child("Disco").find_child("CheckMark").visible = false
	
	if Settings.holiday == true:
		find_child("Holiday").find_child("CheckMark").visible = true
	elif Settings.holiday == false:
		find_child("Holiday").find_child("CheckMark").visible = false
	
	if Settings.narrator == true:
		find_child("Narrator").find_child("CheckMark").visible = true
	elif Settings.narrator == false:
		find_child("Narrator").find_child("CheckMark").visible = false
	
	pun_label.text = str(Settings.pun_button)
	
	if Settings.star_of_the_show == true:
		find_child("Star").find_child("CheckMark").visible = true
	elif Settings.star_of_the_show == false:
		find_child("Star").find_child("CheckMark").visible = false
	
	if Settings.ui_minus == true:
		find_child("UI--").find_child("CheckMark").visible = true
	elif Settings.ui_minus == false:
		find_child("UI--").find_child("CheckMark").visible = true
	
	if Settings.ui_plus == true:
		find_child("UI++").find_child("CheckMark").visible = true
	elif Settings.ui_plus == false:
		find_child("UI++").find_child("CheckMark").visible = true
	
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
func jumpscare_sounds_pressed() -> void:
	jumpscare_sounds_dropdown_active = !jumpscare_sounds_dropdown_active
func normal_jumpscare_sounds_pressed() -> void:
	Settings.jumpscare_sounds = 0
	jumpscare_panel_label.text = "Normal"
	jumpscare_sounds_dropdown_active = false
func quiet_jumpscare_sounds_pressed() -> void:
	Settings.jumpscare_sounds = 1
	jumpscare_panel_label.text = "Quiet"
	jumpscare_sounds_dropdown_active = false
func fun_jumpscare_sounds_pressed() -> void:
	Settings.jumpscare_sounds = 2
	jumpscare_panel_label.text = "\"Fun\""
	jumpscare_sounds_dropdown_active = false

# Misc Settings Buttons
	# Normal
func linux_toggled() -> void:
	Settings.linux = !Settings.linux
func visual_indicators_toggled() -> void:
	Settings.enable_visual_indicators = !Settings.enable_visual_indicators

	# Goofy
func bass_toggled() -> void:
	Settings.bass_mode = !Settings.bass_mode
func car_toggled() -> void:
	Settings.car_mode = !Settings.car_mode
func disco_toggled() -> void:
	Settings.disco_mode = !Settings.disco_mode
func holiday_toggled() -> void:
	Settings.holiday = !Settings.holiday
func narrator_toggled() -> void:
	Settings.narrator = !Settings.narrator
func pun_button_pressed() -> void:
	Settings.pun_button += 1
func star_toggled() -> void:
	Settings.star_of_the_show = !Settings.star_of_the_show
func ui_minus_toggled() -> void:
	Settings.ui_minus = !Settings.ui_minus
func ui_plus_toggled() -> void:
	Settings.ui_plus = !Settings.ui_plus
