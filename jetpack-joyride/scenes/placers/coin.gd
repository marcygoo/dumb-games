extends Area2D

@onready var GM: Node = %GM

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		GM.coin()
		queue_free()
