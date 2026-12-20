# skystones currently in your hand.
class_name Deck
extends Resource

@export var SKYSTONES: Array[SkyStoneData] = []

var FULL : bool = false

func add_to_deck(stone: SkyStoneData) -> void:
	if not SKYSTONES.size() >= 5:
		SKYSTONES.append(stone)
		FULL = (SKYSTONES.size() >= 5)

func remove_from_deck(stone: SkyStoneData) -> void:
	SKYSTONES.erase(stone)
	FULL = (SKYSTONES.size() >= 5)
