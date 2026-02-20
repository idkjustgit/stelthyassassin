extends TileMap

@onready var area1 = $Area2D2

@onready var area2 = $Area2D




func _on_area_2d_2_body_exited(_body: Node2D) -> void:
	position.x -= 100



func _on_area_2d_body_exited(_body: Node2D) -> void:
	position.x += 100
