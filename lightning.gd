extends Node2D
@onready var time: Timer = $Timer


func _ready() -> void:
	time.start()



func _on_timer_timeout() -> void:
	queue_free()
