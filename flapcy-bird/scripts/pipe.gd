extends Node2D

const HEIGHT := 8
const BODY_SCALE_Y := 40.0

@onready var topbottom: Sprite2D = $topbottom
@onready var body: Sprite2D = $body
@onready var killzone: CollisionShape2D = $killzone/CollisionShape2D

var PIPECOLOUR := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 0 red, 1 green, 2 blue
	var x := PIPECOLOUR
	var h := topbottom.texture.get_height()
	
	topbottom.region_rect = Rect2(x, 0, 16, 8)
	body.region_rect = Rect2(x, h-8, 16, 8)
	
	body.centered = false
	body.position = Vector2(-8, 4)
	body.scale.y = BODY_SCALE_Y

	var rect := killzone.shape as RectangleShape2D
	if rect:
		var total_h := HEIGHT + HEIGHT * BODY_SCALE_Y
		rect.size = Vector2(16.0, total_h)
		killzone.position = Vector2(0.0, total_h * 0.5 - 4.0)


func flip() -> void:
	rotate(deg_to_rad(180))
	topbottom.flip_h = not topbottom.flip_h
	body.flip_h = not body.flip_h
