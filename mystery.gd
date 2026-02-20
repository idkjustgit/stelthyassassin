extends StaticBody2D
const KUNAI = preload("res://kunai.tscn")



func _on_area_2d_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
			var m = KUNAI.instantiate()
			add_child(m)
