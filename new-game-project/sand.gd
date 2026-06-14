extends Area3D


func _on_body_entered(_body: Node3D) -> void:
	if _body.is_in_group("player"):
		_body.SPEED = 5
		_body.slow = true

func _on_body_exited(_body: Node3D) -> void:
	if _body.is_in_group("player"):
		_body.slow = false
		_body.SPEED = 25
	pass # Replace with function body.
