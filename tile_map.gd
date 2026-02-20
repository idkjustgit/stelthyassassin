extends TileMap

var ghost = preload("res://ghostofinvisible.tscn")
var kunai = preload("res://kunai.tscn")
var used = ghost
@export var s = 1
@onready var area_2d: Area2D = $Area2D

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	var n = used.instantiate()
	n.position.y = area_2d.position.y
	n.position.x = area_2d.position.x
	get_parent().add_child(n)
