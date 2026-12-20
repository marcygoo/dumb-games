extends Node2D
class_name SkyStone

@export var DATA: SkyStoneData

var OWNED: bool = false

# Called when the node enters the scene tree for the first time.
func setup(DATA_NEW: SkyStoneData) -> void:
	DATA = DATA_NEW
	if DATA:	
		print(DATA.SKYSTONE_NAME)
		print(DATA.TEXTURE)
		print(DATA.SPIKES_NORTH)
		print(DATA.SPIKES_SOUTH)
		print(DATA.SPIKES_EAST)
		print(DATA.SPIKES_WEST)


	print("hi")
	#if DATA: pass
	
