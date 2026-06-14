extends Area3D





func _on_body_entered(_body: Node3D) -> void:
	if _body.is_in_group("player"):
		if _body.coin >= 15:
			_body.car_color = "smok2"
			_body.chang_color = true
	pass # Replace with function body.
