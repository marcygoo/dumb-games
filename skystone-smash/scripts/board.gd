extends Node2D

func _on_skystone_special_played(stone: Skystone, special: SkystoneDAT.Special, mult: int) -> void:
	match special:
		SkystoneDAT.Special.FIREBALL:
			# deal damage to every equal to multiplier to every opposing stone.
			# go through other side array?
			pass
		SkystoneDAT.Special.HEARTBOOST:
			# restore health equal to multipler.
			# CAN overheal (yay bonus health)
			pass
		SkystoneDAT.Special.SHEEPIFY:
			# transforms stone directing opposing into sheep (1 health, 1 attack)
			# IF no opposing target strongest
			pass
		SkystoneDAT.Special.LIGHTNINGBOLT:
			# deal damage equal to multiplier directly to opponent
			pass
