extends Area3D
@onready var a: AnimationPlayer = $AnimationPlayer
@onready var c: CollisionShape3D = $CollisionShape3D

func _ready() -> void:
	a.play("coin move")
func _on_body_entered(_body: Node3D) -> void:
	if _body.is_in_group("player"):
		_body.coin+= 1
		hide()
		c.disabled = true
	pass # Replace with function body.
