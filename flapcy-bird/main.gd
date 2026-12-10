extends Node2D

const PPSC: PackedScene = preload("res://scenes/pipe_placer.tscn")
const OFFSCREEN := 120

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pper.call_deferred()

func pper() -> void:
	var RANDY = randi() % 301
	
	var PP := PPSC.instantiate() as Node2D 
	add_child(PP) 
	PP.global_position = global_position + Vector2(200,(-150+RANDY))
