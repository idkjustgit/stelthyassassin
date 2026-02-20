extends Area2D

@onready var sprite = $AnimatedSprite2D

@onready var timer = $Timer

@onready var timer2: Timer = $Timer2




func _on_timer_timeout() -> void:
	timer2.start()
	Engine.time_scale = 0.3


func _on_body_entered(body: Node) -> void:
	sprite.play('new_animation')
	timer.start()
	print(body, "entered")




func _on_area_entered(area: Area2D) -> void:
	sprite.play('new_animation')
	timer.start()



func _on_timer_2_timeout() -> void:
	get_tree().reload_current_scene()
	Engine.time_scale = 1
