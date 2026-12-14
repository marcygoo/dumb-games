extends Node2D

@onready var sky: Sprite2D = $ParallaxBackground/sky
@onready var player: CharacterBody2D = $player

@onready var UI_START: Label = $UI/StartLabel
@onready var UI_SCORE: Label = $UI/ScoreLabel
@onready var UI_HIGHSCORE: Label = $UI/HighscoreLabel

const PPSC: PackedScene = preload("res://scenes/pipe_placer.tscn")
const GROUNDSC: PackedScene = preload("res://scenes/ground.tscn")
const OFFSCREEN := 120

@export var PIPE_SPACING: float = 400.0
@export var PIPE_GAP: float = 150.0
@export var SPRITE_SCALE: float = 6

var NEXT_PIPE_X: float = 500.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#UI_S
	
	grounder.call_deferred()
	for i in range(3):
		pper.call_deferred()
	sky.region_rect.size = Vector2(get_viewport_rect().size.x*2, get_viewport_rect().size.y*2)

func pper() -> void:
	var SCREENY = get_viewport_rect().size.y/2
	var RANDY = SCREENY + randi_range(-325,-25)
	
	var PP := PPSC.instantiate() as Node2D 
	PP.PIPE_GAP = PIPE_GAP
	PP.SPRITE_SCALE = SPRITE_SCALE
	PP.global_position = Vector2(NEXT_PIPE_X,(-150+RANDY))
	add_child(PP) 

	NEXT_PIPE_X += PIPE_SPACING

func grounder() -> void:
	var SCREENY = get_viewport_rect().size.y/2
	var SCREENX = get_viewport_rect().size.x

	var GROUND := GROUNDSC.instantiate() as Node2D
	GROUND.SPRITE_SCALE = SPRITE_SCALE
	GROUND.scale = Vector2.ONE * SPRITE_SCALE

	var GROUND_SPRITE := GROUND.get_node("Sprite2D") as Sprite2D
	var GROUND_HEIGHT := GROUND_SPRITE.texture.get_height()
	GROUND_SPRITE.region_rect.size = Vector2(SCREENX / SPRITE_SCALE, GROUND_HEIGHT)
	
	GROUND.global_position = Vector2(0, SCREENY-(GROUND_HEIGHT*SPRITE_SCALE)/2)
	
	add_child(GROUND)
