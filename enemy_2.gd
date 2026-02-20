

	 
extends StaticBody2D

const speed = 120

@export var enemy = true
@onready var ray_cast_left: RayCast2D = $"left check"
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_right: RayCast2D = $"right check"

var direction = 1



func _ready() -> void:
	animated_sprite_2d.flip_h = true

func _process(delta: float) -> void:
	position.x  += direction * speed * delta

	if ray_cast_right.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = false
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = true
