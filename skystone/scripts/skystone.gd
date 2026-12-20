extends Control
class_name SkyStone

signal stone_clicked(stone: SkyStone)

@export var DATA: SkyStoneData 

var OWNED: bool = false
var DECKED: bool = false

func _ready() -> void:
	setup(preload("res://resources/skystones/inhuman_shield.tres"))

# Called when the node enters the scene tree for the first time.
func setup(DATA_NEW: SkyStoneData) -> void:
	DATA = DATA_NEW
	set_spikes(DATA.SPIKES_NORTH, "North")
	set_spikes(DATA.SPIKES_EAST, "East")
	set_spikes(DATA.SPIKES_SOUTH, "South")
	set_spikes(DATA.SPIKES_WEST, "West")
	print(DATA.SPIKES_NORTH)
	print(DATA.SPIKES_EAST)
	print(DATA.SPIKES_SOUTH)
	print(DATA.SPIKES_WEST)


	print("hi")
	#if DATA: pass

func set_spikes(spikes: int, direction: String) -> void:
	var spike: Sprite2D
	
	match direction:
		"North":
			spike = $spikes_north
		"East":
			spike = $spikes_east
		"South":
			spike = $spikes_south
		"West":
			spike = $spikes_west

	if spikes == 0:
		spike.visible = false
		return
	
	spike.region_rect.position.y = 2 * (spikes - 1)

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		stone_clicked.emit(self) 
