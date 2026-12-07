extends CharacterBody2D

var SPEED = 400
var STARTTY: Vector2 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ranrotation = randf_range(0.0, TAU)
	velocity = Vector2.RIGHT.rotated(ranrotation) * SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		# Reflect velocity off the surface normal of whatever we hit
		velocity = velocity.bounce(collision.get_normal())
		print("Bounce!")	
#

func reset():
	get_tree().reload_current_scene()
