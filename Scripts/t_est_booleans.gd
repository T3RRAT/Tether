extends Node3D

var slices = 2
@onready var csg_base = $CSGMesh3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	for i in slices:
		csg_base.bake_static_mesh()
		pass
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
