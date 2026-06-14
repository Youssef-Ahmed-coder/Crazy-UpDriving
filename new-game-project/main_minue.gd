extends Node2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("htp"):
		get_tree().change_scene_to_file("res://how_to_play.tscn")
	elif Input.is_action_just_pressed("press"):
		get_tree().change_scene_to_file("res://mape.tscn")
		pass
	pass
