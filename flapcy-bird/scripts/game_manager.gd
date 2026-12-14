extends Node

@onready var UI_SCORE: Label = $"../CanvasLayer/UI/ScoreLabel"
@onready var UI_HISCORE: Label = $"../CanvasLayer/UI/HighscoreLabel"

const SAVE := "user://hiscore.save"

var SCORE = 0
var HISCORE = 0

func _ready() -> void:
	loadSave()
	updater()

func scorer():
	SCORE += 1
	print("hi lol")
	if SCORE >= HISCORE:
		HISCORE = SCORE
		saveSave()
	updater()

func updater():
	UI_SCORE.text = "SCORE: %d" % SCORE
	UI_HISCORE.text = "HIGHSCORE: %d" % HISCORE
	
func saveSave():
	var file := FileAccess.open(SAVE, FileAccess.WRITE)
	if file:
		file.store_var(HISCORE)
		
func loadSave():
	if FileAccess.file_exists(SAVE):
		var file := FileAccess.open(SAVE, FileAccess.READ)
		if file:
			HISCORE = file.get_var()
