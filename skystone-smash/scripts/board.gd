extends Node2D
class_name Board

# health
var HEALTH: int = 10
var OPP_HEALTH: int = 10

#board 
var BOARD: Dictionary = {} # Maps Vector2i -> SkystoneDAT
var BOARD_HEIGHT: int = 3
var BOARD_WIDTH: int = 2

#hand
# var HAND ???
var OPP_HAND: Array[SkystoneDAT] = []

var IS_YOUR_TURN: bool = false

func _ready() -> void:
	for x in BOARD_WIDTH:
		for y in BOARD_HEIGHT:
			BOARD[Vector2i(x, y)] = null
			
func _refresh() -> void:
	pass
			
func play_stone(stone: Skystone, pos: Vector2i):
	if _is_in_bounds(pos):
		print("Out of bounds.")
		return
	
	if _is_empty(pos):
		print("Space already occupied.")
		return
	
	BOARD[pos.x][pos.y] = stone
	stone.special_played.connect(_on_skystone_special_played)
	stone.played(pos)
	
	# now check in front/behind depending on turn
	if IS_YOUR_TURN:
		attack(BOARD[pos.x][pos.y] ,BOARD[1][pos.y])
	else:
		attack(BOARD[pos.x][pos.y], BOARD[0][pos.x])

func _is_in_bounds(pos: Vector2i) -> bool:
	return pos.x < 0 or pos.x >= BOARD_WIDTH or pos.y < 0 or pos.y >= BOARD_HEIGHT
	
func _is_empty(pos: Vector2i) -> bool:
	return _is_in_bounds(pos) and BOARD[pos.x][pos.y] == null


func attack(stone: Skystone, opp: Skystone):
	opp.DATA.HEALTH -= stone.DATA.DAMAGE

func _on_skystone_special_played(stone: Skystone, special: SkystoneDAT.Special, mult: int, pos: Vector2i) -> void:
	match special:
		SkystoneDAT.Special.FIREBALL:
			# deal damage to every equal to multiplier to every opposing stone.
			# go through other side array?
			pass
		SkystoneDAT.Special.HEARTBOOST:
			# restore health equal to multipler.
			# CAN overheal (yay bonus health)
			if IS_YOUR_TURN:
				HEALTH += mult
			else:
				OPP_HEALTH += mult
				
		SkystoneDAT.Special.SHEEPIFY:
			# transforms stone directing opposing into sheep (1 health, 1 attack)
			# IF no opposing target strongest
			
			#POS MIGHT NOT WORK???? IDK WHAT VECTOR2I IT GIVES
			if IS_YOUR_TURN:	
				BOARD[1][pos.y] = preload("res://resources/skystones/sheep.tres")
			else:
				BOARD[0][pos.y] = preload("res://resources/skystones/sheep.tres")
		SkystoneDAT.Special.LIGHTNINGBOLT:
			if IS_YOUR_TURN:
				OPP_HEALTH -= mult
			else:
				HEALTH -= mult
