extends Node2D

@export var DECK: Deck
@export var COLLECTION: Collection

const OBJ_SKYSTONE = preload("res://objects/skystone.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func refresh() -> void:
	pass
	
func _spawn_stone(stone: SkyStoneData) -> void:
	pass
	
func _on_stone_clicked(stone: SkyStone) -> void:
	if stone.DECKED:
		DECK.remove_from_deck(stone)
	elif not DECK.FULL:
		DECK.add_to_deck(stone)
	
	refresh()
