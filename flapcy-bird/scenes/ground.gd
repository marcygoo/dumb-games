extends Node2D

@onready var player: CharacterBody2D = $"../player"
@onready var cam: Camera2D = $"../player/Camera2D"
@onready var SPRITE: Sprite2D = $Sprite2D

var SPRITE_SCALE: float = 6

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = cam.global_position.x
	SPRITE.region_rect.position.x = cam.global_position.x / SPRITE_SCALE
