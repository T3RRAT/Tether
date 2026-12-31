extends Node3D

# Maybe we can have it so that this script is tutorial only then switch it later for custom script each night?\
# we can use the attach script function when we do need to do stuff
# so we can fudge up this script as much as i want
# lets go freaking wild baby!!!!!!

# Game Items
@onready var game = $".."
var rim_mat = preload("res://Scenes/Hovering Material.material")
@onready var computer_items = $"../Computer Items"

# Tutorial Items
@onready var cam_base_pos = $"Tutorial Items/Tut Camera Lerp"
@onready var camera = $"Tutorial Items/Tut Cam"
@onready var animation = $"Tutorial Items/tut animation"
@onready var door_open_timer = $"Tutorial Items/Door timer"
@onready var unnessasary_flash_rect = $"Tutorial Items/Unnessasary flash"
@onready var title = $"Tutorial Items/Title Card or smthing"
@onready var title_timer = $"Tutorial Items/Title Card or smthing/Title Timer"
@onready var door_light_highlight = $"Tutorial Items/Door Area tut/SpotLight3D"
@onready var area_lights = $"Tutorial Items/Area Lights"
@onready var final_timer = $"Tutorial Items/Final Timer"

@onready var label_a_d = $"Tutorial Items/2D Tutorial Stuff/Use A & D"
@onready var a_d_count = $"Tutorial Items/2D Tutorial Stuff/Use A & D/Count"
@onready var p1_tut_timer = $"Tutorial Items/2D Tutorial Stuff/Use A & D/Finished p1"

@onready var label_s = $"Tutorial Items/2D Tutorial Stuff/Turnaround With S"
@onready var s_count = $"Tutorial Items/2D Tutorial Stuff/Turnaround With S/Count"
@onready var p2_tut_timer = $"Tutorial Items/2D Tutorial Stuff/Turnaround With S/Finished p2"

@onready var label_spacebar = $"Tutorial Items/2D Tutorial Stuff/Pulse with Space"

var light_energy_max = 0.3

var mouse_in = false
var can_interact := true
var current_object = null
var at_door = false
var at_final_pos := false

var turn_title_trans := false

var tut_text_counter := 0
var left_and_right_count = 0
var called_timer_label_1 = false
var left_yes := false
var right_yes := false

var count_a_d_finished = false
var count_turnaround_finished = false
var turnaround_yes := false

var turn_around_count = 0
var called_timer_label_2 = false

var trans = Color(1,1,1,0)
var cis = Color(1,1,1,1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	print(find_child("Door Area"))
	print(cam_base_pos.global_position)
	unnessasary_flash_rect.color = trans
	unnessasary_flash_rect.visible = true
	camera.position = cam_base_pos.position
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Camera lerping functionality
	camera.rotation.y = lerp_angle(camera.rotation.y, cam_base_pos.rotation.y, 0.2)
	#print(cam_base_pos.rotation_degrees)
	
	if mouse_in == true:
		if animation.is_playing() == false:
			door_light_highlight.light_energy = lerp(door_light_highlight.light_energy, light_energy_max, delta * 2)
			if Input.is_action_just_pressed("Test Click"):
				interaction()
				door_open_timer.start()
		else:
			door_light_highlight.light_energy = lerp(door_light_highlight.light_energy, 0.0, delta * 2)
	else:
		door_light_highlight.light_energy = lerp(door_light_highlight.light_energy, 0.0, delta * 2)
	
	if game.tut == true:
		if at_final_pos == true:
			label_spacebar.modulate = lerp(label_spacebar.modulate, cis, delta * 2)
			if Input.is_action_just_pressed("Confirm Action"):
				print("tut p1 finished biyatch")
				game.camLocation = 0
				game.ambiance.play()
				unnessasary_flash_rect.color = cis
				label_spacebar.visible = false
				title.visible = true
				title_timer.start()
				area_lights.visible = false
				game.light_container.visible = true
				game.sea_angel.spawn_timer.start()
				game.tut = false
		
		# maybe a flash as lights all turn on (DONE)
		# then we have game name flash and scale downwards and backwards as transparency turns up (DONE)
		# would sync with pulse system (MOSTLY)
		# Also add sounds (NEED TO)
		# Turn off the door highlight (DONE)
		# We have audio play reporting of situation
			# Audio Script:
				# Hello, uh this thing should be working now. Sorry for late notice but we need to
				# make this snappy. why am i writing this here go to obsidian fool
		# subtitles
		
	
	unnessasary_flash_rect.color = lerp(unnessasary_flash_rect.color, trans, delta * 2)
	
	if turn_title_trans == true:
		title.modulate = lerp(title.modulate, trans, delta * 2)
	
	
	
	if game.inLeft == true && left_yes == false:
		left_and_right_count += 1
		left_yes = true
	if game.inRight == true && right_yes == false:
		left_and_right_count += 1
		right_yes = true
	
	if game.inRight == true && game.inLeft == true && turnaround_yes == false:
		
		turn_around_count += 1
		turnaround_yes = true
		
	
	
	if left_and_right_count >= 2 && called_timer_label_1 == false:
		
		p1_tut_timer.start()
		called_timer_label_1 = true
		
	if turn_around_count >= 1 && called_timer_label_2 == false:
		
		p2_tut_timer.start()
		called_timer_label_2 = true
		
	
	
	
	# Label Text Stuff
	a_d_count.text = type_convert(left_and_right_count, TYPE_STRING) + "/2"
	s_count.text = type_convert(turn_around_count, TYPE_STRING) + "/1"
	
	if count_a_d_finished == true && count_turnaround_finished == false:
		label_a_d.offset_transform_position.y = lerp(label_a_d.offset_transform_position.y, 60.0, delta * 2)
		label_s.modulate = lerp(label_s.modulate, cis, delta * 2)
	if count_a_d_finished == true && count_turnaround_finished == true:
		label_a_d.offset_transform_position.y = lerp(label_a_d.offset_transform_position.y, 60.0, delta * 2)
		label_s.offset_transform_position.y = lerp(label_s.offset_transform_position.y, 60.0, delta * 2)
	
	
	
	
	
	pass


# Custom Functions
func interaction():
	can_interact = false
	print("Interacting")
	#game.doorClose = false
	# we want to play the animation to get the camera there
	# then we shall go as intended, close this script
	animation.play("Back to Front")



func _on_door_area_mouse_entered() -> void:
	
	print("in")
	mouse_in = true
	#game.door.set_surface_override_material(0, rim_mat)
	#game.door.set_surface_override_material(2, rim_mat)
	#game.door.set_surface_override_material(3, rim_mat)
	
	pass # Replace with function body.


func _on_door_area_mouse_exited() -> void:
	
	print("out")
	mouse_in = false
	#game.door.set_surface_override_material(0, null)
	#game.door.set_surface_override_material(2, null)
	#game.door.set_surface_override_material(3, null)
	
	pass # Replace with function body.



func _on_tut_animation_animation_finished(anim_name: StringName) -> void:
	
	game.cam.make_current()
	game.computer.visible = true
	at_final_pos = true
	computer_items.visible = true
	
	
	pass # Replace with function body.


func _on_door_timer_timeout() -> void:
	game.doorClose = false
	pass # Replace with function body.


func _on_title_timer_timeout() -> void:
	turn_title_trans = true
	final_timer.start()
	pass # Replace with function body.


func _on_final_timer_timeout() -> void:
	visible = false
	set_script(null)
	pass # Replace with function body.


func _on_finished_p_1_timeout() -> void:
	
	count_a_d_finished = true
	
	pass # Replace with function body.


func _on_finished_p_2_timeout() -> void:
	
	count_turnaround_finished = true
	
	pass # Replace with function body.
