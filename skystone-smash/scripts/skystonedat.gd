extends Resource
class_name SkystoneDAT

enum Special {
	NONE,
	FIREBALL,
	HEARTBOOST,
	SHEEPIFY,
	LIGHTNINGBOLT
}

@export var SKYSTONE_NAME: String = "Chompy"
@export var TEXTURE: Texture2D

@export_group("Stats")
@export_range(0, 4) var HEALTH: int = 0
@export_range(0, 4) var DAMAGE: int = 0

@export_group("Special")
@export var SPECIAL: Special = Special.NONE
@export_range(1, 4) var SPECIAL_MULT: int = 1
@export var SPECIAL_TEXTURE: Texture2D
