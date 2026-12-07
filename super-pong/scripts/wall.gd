extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_enter)
	
func _on_body_enter(body: Node2D) -> void:
	if body.name == "ball":
		print("Hello world")
		body.reset()
