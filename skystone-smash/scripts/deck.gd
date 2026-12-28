extends Resource
class_name Deck

@export var DECK: Array[SkystoneDAT] = []

func _init() -> void:
	# starter deck
	if DECK.is_empty():
		DECK = [
			preload("res://resources/skystones/bad_juju.tres")
		]
