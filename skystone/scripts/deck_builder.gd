extends Control

@export var DECK: Deck
@export var COLLECTION: Collection

@onready var deck_container: Container = $deck_container
@onready var collection_container: GridContainer = $collection/GridContainer

const OBJ_SKYSTONE = preload("res://objects/skystone.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	refresh()

func refresh() -> void:
	for stone: SkyStoneData in COLLECTION.SKYSTONES:
		var amount: int = COLLECTION.SKYSTONES[stone]
		_spawn_stone(stone, collection_container, amount)
	
func _spawn_stone(stone: SkyStoneData, slot: Container, amount: int) -> void:
	for i in amount:
		var new_stone: SkyStone = OBJ_SKYSTONE.instantiate()
		slot.add_child(new_stone)
		new_stone.setup(stone)
		new_stone.stone_clicked.connect(_on_stone_clicked)
	pass
	
func _on_stone_clicked(stone: SkyStone) -> void:
	if stone.DECKED:
		DECK.remove_from_deck(stone)
		print("hi!")
	elif not DECK.FULL:
		DECK.add_to_deck(stone)
		print("hi!")

	refresh()
