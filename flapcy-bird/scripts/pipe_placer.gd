extends Area2D

@onready var GM: Node = $"../GameManager"

const PIPESC: PackedScene = preload("res://scenes/pipe.tscn")

func _ready() -> void:
	piper.call_deferred()
	
func piper() -> void:
	var PIPECOLOUR = randi() % 3 * 16
	
	var PIPETOP := PIPESC.instantiate() as Node2D
	PIPETOP.PIPECOLOUR = PIPECOLOUR
	get_parent().add_child(PIPETOP)
	PIPETOP.global_position = global_position - Vector2(0,150)
	PIPETOP.global_scale = global_scale * 6
	PIPETOP.flip()
	
	var PIPEBOTTOM := PIPESC.instantiate() as Node2D
	PIPEBOTTOM.PIPECOLOUR = PIPECOLOUR
	get_parent().add_child(PIPEBOTTOM)
	PIPEBOTTOM.global_position = global_position + Vector2(0,150)
	PIPEBOTTOM.global_scale = global_scale * 6
 
func _on_body_entered(body: Node2D) -> void:	
	GM.scorer()
