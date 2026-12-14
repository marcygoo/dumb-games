extends CharacterBody2D

@onready var timer: Timer = $Timer
@onready var birb: Sprite2D = $Sprite2D

@onready var UI_START: Label = $"../CanvasLayer/UI/StartLabel"

const SPEED = 400.0
const JUMP_VELOCITY = -400.0

var STARTED := false

func _process(delta: float) -> void:
	# rotate jumpy
	if not timer.is_stopped():
		# stop on angle
		if not rotation_degrees >= 30:
			rotation += 1 * delta
	else:
		rotation = move_toward(rotation, 0.0, 1.0 * delta)
		birb.region_rect = Rect2(0, 0, 11, 8)

func _physics_process(delta: float) -> void:
	# Add the gravity.

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):
		if not STARTED:
			STARTED = true
			UI_START.hide()
		birb.region_rect = Rect2(11, 0, 11, 8)
		velocity.y = JUMP_VELOCITY
		velocity.x = SPEED
		timer.start()	
	
	if not STARTED:
		return
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		

	move_and_slide()
	
func dead() -> void:
	velocity.x = 0
	velocity.y = 0
