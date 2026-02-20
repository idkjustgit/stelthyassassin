extends CharacterBody2D
@onready var ray: RayCast2D = $RayCast2D
@onready var ray2: RayCast2D = $RayCast2D2
@onready var player: CharacterBody2D = $"../player"
@onready var timer: Timer = $Timer
@onready var rayup: RayCast2D = $RayCast2D4
@onready var raydown: RayCast2D = $RayCast2D3
#make atk3
@onready var mystery: StaticBody2D = $StaticBody2D

var side = Vector2(0, 300)
var cooldown = false
var start = false
var atkchange = true
var movetrue = Vector2(850,0)
var atk = 0
var weak = false
var atkstart = false
var playerpos = player

func _physics_process(delta: float) -> void:
	if atk == 1:
		position += movetrue * delta
		if ray.is_colliding(): 
			if atkstart == true:
				position.x -= 10
				atkstart = false
				movetrue = Vector2(-850, 0)
				print("1")
			else:
				atk = 2
		if ray2.is_colliding():
			if atkstart == true: 
				position.x += 10
				atkstart = false
				movetrue = Vector2(850, 0)
				print("2")
			else:
				atk = 2
		atkstart = false
		if atk == 0:
			position += movetrue * delta
			atkstart = false
	if atk == 2 or 4 and atkstart == true:
		add_child(preload("res://lightning.tscn").instantiate())
		timer.start()
		print(atkstart)
		atkstart = false#for some reason this doesnt summon just one but does it forever
	if atk == 3 and atkstart == true:
		mystery.position = Vector2(0,800)
		atkstart = false


func _on_area_2d_3_body_entered(body: Node2D) -> void:
	if body.name == "player" and not start == true:
		start = true
		atk = 1
		print(atk)


func _on_timer_timeout() -> void:
	if atk == 2:
		atk = 3
		atkstart = true
	if atk == 4:
		atkstart = true
		atk = 1
