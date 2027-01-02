extends Node

var expedition = 0
var expedition_portion = 0 # 0 = "night" section, 1 = second half of night section, 2 = "rest" section
var needed_samples

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	# Depending on the night number (expedition) we do x
	match expedition:
		0:
			needed_samples = 50
		1:
			needed_samples = 100
		2:
			needed_samples = 150
		3:
			needed_samples = 200
		4:
			needed_samples = 350
		5:
			needed_samples = 150
	
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
