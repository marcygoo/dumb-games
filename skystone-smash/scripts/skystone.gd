extends Sprite2D
class_name Skystone

signal special_played(stone: Skystone, special: SkystoneDAT.Special, mult: int, pos: Vector2i)

@export var DATA: SkystoneDAT

func played(pos: Vector2i) -> void:
	if DATA and DATA.SPECIAL != SkystoneDAT.Special.NONE:
		special_played.emit(self, DATA.special, DATA.mult, )
