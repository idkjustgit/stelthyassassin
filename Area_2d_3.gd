extends Area2D

var start = 0
var y = false






func _on_body_entered(body: Node2D) -> void:
	start = 1
	y = true
	print(body)
