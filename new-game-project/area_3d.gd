extends Area3D

func _on_body_entered(_body: Node3D) -> void:
	if _body.is_in_group("player"):
		get_tree().reload_current_scene()
