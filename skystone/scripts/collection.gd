# all unlocked stones avaliable to be dragged into your hand.
class_name Collection
extends Resource

# skystone, amount
@export var SKYSTONES : Dictionary[SkyStoneData, int] = {}

func _init() -> void:
	# starter collection
	if SKYSTONES.is_empty():
		SKYSTONES = {
			preload("res://resources/skystones/blaster_troll.tres"): 10,
			preload("res://resources/skystones/drow_archer.tres"): 1,
			preload("res://resources/skystones/drow_lance_master.tres"): 1,
			preload("res://resources/skystones/inhuman_shield.tres"): 1
		}
