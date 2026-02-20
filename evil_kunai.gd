extends Area2D
@onready var shoot_timer: Timer = $"shoot timer"
@onready var deathtimer: Timer = $"death timer"
var f = false
var s = Vector2(300, 0)

func _ready() -> void:
	position  = Vector2(0, -700)

func _physics_process(delta: float) -> void:
	if f == true:
		position += s * delta
func _on_shoot_timer_timeout() -> void:
	f = true





func _on_body_entered(body: Node2D) -> void:
	if body. name == "player":
		deathtimer.start()
		Engine.time_scale = 0.3



func _on_death_timer_timeout() -> void:
	get_tree().reload_current_scene()
	Engine.time_scale = 1
