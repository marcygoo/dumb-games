extends CharacterBody2D

const SPEED = 400.0

func _physics_process(delta: float) -> void:
	# get direction
	var direction := -1 if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_up") else 1 if Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_down") else 0
	
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
