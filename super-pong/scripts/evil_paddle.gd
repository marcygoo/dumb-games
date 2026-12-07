extends CharacterBody2D

@export var ball: CharacterBody2D

const SPEED = 600.0
var BALLPOS: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	BALLPOS = ball.global_position

func _physics_process(delta: float) -> void:
	# get direction
	BALLPOS = ball.global_position
	var direction = (BALLPOS - position).normalized()

	velocity.y = direction.y * SPEED

	move_and_slide()
	
