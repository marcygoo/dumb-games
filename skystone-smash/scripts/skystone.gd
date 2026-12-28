extends Sprite2D
class_name Skystone

signal special_played(stone: Skystone, special: SkystoneDAT.Special, mult: int)

@export var DATA: SkystoneDAT

func played(stone: Skystone, special: SkystoneDAT.Special, mult: int) -> void:
	if DATA and DATA.SPECIAL != SkystoneDAT.Special.NONE:
		special_played.emit(self, DATA.special, DATA.mult)
