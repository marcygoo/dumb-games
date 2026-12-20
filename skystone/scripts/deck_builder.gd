extends Control

@export var DECK: Deck
@export var COLLECTION: Collection

@onready var deck_container: Container = $VBoxContainer/deck_container
@onready var collection_container: Container = $VBoxContainer/collection/HBoxContainer

const OBJ_SKYSTONE = preload("res://objects/skystone.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	refresh()

func refresh() -> void:
	print("Deck size: ", DECK.SKYSTONES.size())
	for child in collection_container.get_children():
		child.queue_free()
	for child in deck_container.get_children():
		child.queue_free()
		
	for stone: SkyStoneData in COLLECTION.SKYSTONES:
		var amount: int = COLLECTION.SKYSTONES[stone]
		_spawn_stone(stone, collection_container, amount, false)
		
	for stone: SkyStoneData in DECK.SKYSTONES:
		_spawn_stone(stone, deck_container, 1, true)
	
func _spawn_stone(stone: SkyStoneData, slot: Container, amount: int, decked: bool) -> void:
	for i in amount:
		var new_stone: SkyStone = OBJ_SKYSTONE.instantiate()
		slot.add_child(new_stone)
		new_stone.DECKED = decked
		new_stone.setup(stone)
		new_stone.stone_clicked.connect(_on_stone_clicked)
	
func _on_stone_clicked(stone: SkyStone) -> void:
	if stone.DECKED:
		DECK.remove_from_deck(stone.DATA)
		stone.DECKED = !stone.DECKED
		print("Removed from deck!!")
	elif not DECK.FULL:
		DECK.add_to_deck(stone.DATA)
		stone.DECKED = !stone.DECKED
		print("Added to deck!!")

	refresh()
