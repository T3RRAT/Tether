extends Node2D

@onready var cursor_filt = $"Cursor Sprite Filter"
@onready var cursor_norm = $"../Cursor & Panel Canvas/Cursor Sprite Norm"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	cursor_filt.global_position = get_global_mouse_position()
	cursor_norm.global_position = get_global_mouse_position() + get_viewport_rect().size/2
	
	pass
