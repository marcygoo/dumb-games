extends StaticBody2D

@onready var PLAYER: CharacterBody2D = %player
@onready var CAM: Camera2D = PLAYER.get_node("Camera2D")
@onready var SPRITE: Sprite2D = $Sprite2D

@export var SPRITE_SCALE: float = 3

func _ready() -> void:
	var SCREENX = get_viewport_rect().size.x

	var HEIGHT := SPRITE.texture.get_height()
	
	SPRITE.region_rect.size = Vector2(SCREENX / SPRITE_SCALE, HEIGHT)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = CAM.global_position.x
	SPRITE.region_rect.position.x = CAM.global_position.x / 3
