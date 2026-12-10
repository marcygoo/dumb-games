extends Node

var SCORE = 0
var HISCORE = 0

func scorer():
	SCORE += 1
	print("hi lol")
	if SCORE >= HISCORE:
		HISCORE = SCORE
