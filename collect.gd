extends Area2D

var networth = 0


func _on_body_entered(_body) -> void:
	queue_free()
	networth += 1 



func _on_area_entered(_area) -> void:
	queue_free()
	networth += 1 
