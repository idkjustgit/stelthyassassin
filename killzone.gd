extends Area2D

@onready var timer = $Timer


func _on_body_entered(body) -> void:
	if body.name == "player":
		timer.start()
		Engine.time_scale = 0.3


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
	Engine.time_scale = 1
