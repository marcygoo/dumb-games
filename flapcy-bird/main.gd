extends Node2D

const PPSC: PackedScene = preload("res://scenes/pipe_placer.tscn")
const OFFSCREEN := 120

@export var PIPE_SPACING: float = 400.0
@export var PIPE_GAP: float = 150.0
@export var SPRITE_SCALE: float = 6

var NEXT_PIPE_X: float = 200.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(3):
		pper.call_deferred()

func pper() -> void:
	var SCREENY = get_viewport_rect().size.y/2
	var RANDY = SCREENY + randi_range(-325,-25)
	
	var PP := PPSC.instantiate() as Node2D 
	PP.PIPE_GAP = PIPE_GAP
	PP.SPRITE_SCALE = SPRITE_SCALE
	PP.global_position = Vector2(NEXT_PIPE_X,(-150+RANDY))
	add_child(PP) 

	NEXT_PIPE_X += PIPE_SPACING
