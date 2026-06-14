extends StaticBody3D

@onready var an: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	an.play("coin move")
	
	pass # Replace with function body.
