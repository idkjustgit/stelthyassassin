extends Area2D

@export var l= "res://lvl2.tscn"


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" :  
		get_tree().change_scene_to_file(l)
