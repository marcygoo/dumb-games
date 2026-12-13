extends Area2D

@onready var GM: Node = $"../GameManager"
@onready var FLAPCY: Node2D = get_parent()
@onready var NOTIFIER: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

const PIPESC: PackedScene = preload("res://scenes/pipe.tscn")

var PIPE_GAP: float = 150.0
var SPRITE_SCALE: float = 6

func _ready() -> void:
	piper.call_deferred()
	
func piper() -> void:
	NOTIFIER.scale = Vector2.ONE * SPRITE_SCALE
	
	var PIPECOLOUR = randi() % 3 * 16
	
	var PIPETOP := PIPESC.instantiate() as Node2D
	PIPETOP.PIPECOLOUR = PIPECOLOUR
	PIPETOP.position = Vector2(0, -PIPE_GAP)
	PIPETOP.scale = Vector2.ONE * SPRITE_SCALE
	add_child(PIPETOP)
	PIPETOP.flip()
	
	var PIPEBOTTOM := PIPESC.instantiate() as Node2D
	PIPEBOTTOM.PIPECOLOUR = PIPECOLOUR
	PIPEBOTTOM.position = Vector2(0, PIPE_GAP)
	PIPEBOTTOM.scale = Vector2.ONE * SPRITE_SCALE
	add_child(PIPEBOTTOM)
 
func _on_body_entered(body: Node2D) -> void:
	GM.scorer()
	FLAPCY.pper.call_deferred()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if global_position.x < get_viewport().get_camera_2d().global_position.x:
		queue_free()
