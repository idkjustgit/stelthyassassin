extends CharacterBody2D

@onready var timer: Timer = $timer
var health = 9
@export var startpos:Vector2 = Vector2(1,1)
var push = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if push == true:
		position += Vector2(500,0)*delta
	move_and_slide()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("lava"):
		position = startpos
		health -= 3
	if body.is_in_group("weapons"):
		push = true
		timer.start()

func _on_timer_timeout() -> void:
	push = false
