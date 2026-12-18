extends CharacterBody2D


const SPEED = 300.0
const THRUST = -1500.0
const JET_SPEED = -400.0

func _process(delta: float) -> void:
	velocity.x = SPEED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_pressed("ui_accept"):
		velocity.y += THRUST * delta
		velocity.y = max(velocity.y, JET_SPEED)

	move_and_slide()
