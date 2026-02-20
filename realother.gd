extends Area2D

@onready var timer = $"../Timer"
@onready var sprite = $AnimatedSprite2D2

func _on_body_entered(body: Node2D) -> void:
	timer.start()
	timer.stop()
	sprite.play("new_animation")



func _on_area_entered(area: Area2D) -> void:
	timer.start()
	timer.stop()
	sprite.play("new_animation")
