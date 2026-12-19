extends Node3D

# Maybe we can have it so that this script is tutorial only then switch it later for custom script each night?\
# we can use the attach script function when we do need to do stuff
# so we can fudge up this script as much as i want
# lets go freaking wild baby!!!!!!

# Game Items
@onready var game = $".."
var rim_mat = preload("res://Scenes/Hovering Material.material")

# Tutorial Items
@onready var cam_base_pos = $"Tutorial Items/Tut Camera Lerp"
@onready var camera = $"Tutorial Items/Tut Cam"
@onready var animation = $"Tutorial Items/tut animation"
@onready var door_open_timer = $"Tutorial Items/Door timer"
@onready var unnessasary_flash_rect = $"Tutorial Items/Unnessasary flash"
@onready var title = $"Tutorial Items/Title Card or smthing"
@onready var title_timer = $"Tutorial Items/Title Card or smthing/Title Timer"



var mouse_in = false
var can_interact := true
var current_object = null
var at_door = false
var at_final_pos := false

var turn_title_trans := false

var trans = Color(1,1,1,0)
var cis = Color(1,1,1,1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	print(find_child("Door Area"))
	print(cam_base_pos.global_position)
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Camera lerping functionality
	camera.rotation.y = lerp_angle(camera.rotation.y, cam_base_pos.rotation.y, 0.2)
	#print(cam_base_pos.rotation_degrees)
	
	if mouse_in == true:
		if Input.is_action_just_pressed("Test Click"):
			
			interaction()
			
			door_open_timer.start()
		
	
	if game.tut == true:
		if Input.is_action_just_pressed("Confirm Action"):
			print("tut p1 finished biyatch")
			game.camLocation = 0
			game.ambiance.play()
			unnessasary_flash_rect.color = cis
			title.visible = true
			title_timer.start()
			game.tut = false
		
		# maybe a flash as lights all turn on
		# then we have game name flash and scale downwards and backwards as transparency turns up
		# would sync with pulse system
		# Also add sounds
		
	
	unnessasary_flash_rect.color = lerp(unnessasary_flash_rect.color, trans, delta * 2)
	
	if turn_title_trans == true:
		title.modulate = lerp(title.modulate, trans, delta * 2)
	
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
	game.door.set_surface_override_material(0, rim_mat)
	game.door.set_surface_override_material(2, rim_mat)
	game.door.set_surface_override_material(3, rim_mat)
	
	pass # Replace with function body.


func _on_door_area_mouse_exited() -> void:
	
	print("out")
	mouse_in = false
	game.door.set_surface_override_material(0, null)
	game.door.set_surface_override_material(2, null)
	game.door.set_surface_override_material(3, null)
	
	pass # Replace with function body.



func _on_tut_animation_animation_finished(anim_name: StringName) -> void:
	
	game.cam.make_current()
	game.computer.visible = true
	at_final_pos = true
	
	pass # Replace with function body.


func _on_door_timer_timeout() -> void:
	game.doorClose = false
	pass # Replace with function body.


func _on_title_timer_timeout() -> void:
	turn_title_trans = true
	pass # Replace with function body.
