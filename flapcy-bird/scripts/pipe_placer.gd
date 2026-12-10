extends Area2D

@onready var GM: Node = $"../GameManager"

const PIPESC: PackedScene = preload("res://scenes/pipe.tscn")

func _ready() -> void:
	piper.call_deferred()
	
func piper() -> void:
	var PIPETOP := PIPESC.instantiate() as Node2D
	get_parent().add_child(PIPETOP)
	PIPETOP.global_position = global_position + Vector2(0,200)
	
	var PIPEBOTTOM := PIPESC.instantiate() as Node2D
	get_parent().add_child(PIPEBOTTOM)
	PIPEBOTTOM.global_position = global_position - Vector2(0,200)

func _on_body_entered(body: Node2D) -> void:	
	GM.scorer()
