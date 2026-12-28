extends Resource
class_name Hand

signal new_hand

@export var MAX: int = 6
@export var HAND: Array[SkystoneDAT] = []

func add(stone: SkystoneDAT) -> bool:
	if is_full() or stone == null:
		return false
	HAND.append(stone)
	new_hand.emit()
	return true
	
func remove(stone: SkystoneDAT) -> bool:
	var i: int = HAND.find(stone)
	if i != -1:
		HAND.remove_at(i)
		new_hand.emit()
		return true
	return false
	
func is_full() -> bool:
	return HAND.size() >= MAX
