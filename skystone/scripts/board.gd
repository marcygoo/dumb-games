extends Node2D

@export var DECK_PLAYER: Deck
@export var DECK_OPP: Deck

const OBJ_SKYSTONE = preload("res://objects/skystone.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_STONE_CLICKED(stone: SkyStone) -> void:
	print("click!")
