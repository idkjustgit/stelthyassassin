extends Area2D

var throw = Vector2(500, 0)
@onready var c: CollisionShape2D = $CollisionShape2D
@onready var a: AnimatedSprite2D = $AnimatedSprite2D
var m = false
var owned = false
var side  = 1
# Called when the node enters the scene tree for the first time.

var ENEMY_2 = preload("res://enemy2.tscn").get_class()

func _ready() -> void:
	position = Vector2(25, -20)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	if m == true:
		position -= throw * delta * side
	if owned == true:
		if get_parent().velocity.x > 0:
			side = -1
			$AnimatedSprite2D.flip_h = true
		if get_parent().velocity.x < 0:
			side = 1
			$AnimatedSprite2D.flip_h = false
		if Input.is_action_just_pressed("ui_text_backspace"):
			m = true
			owned = false
			print(get_parent().position)
			print(position)




func _on_body_entered(body: Node):
	print(body.get_groups())
	if body.is_in_group("player") and owned == false:
		self.call_deferred("reparent", body)
		owned = true
		position.y -= 30
	if owned == false:
		if body is TileMap and not is_in_group("enemies"):
			queue_free()
			print(body)
	if body.is_in_group("enemies"):
		body.queue_free()
		queue_free()
		if Engine.time_scale == 0.3:
			Engine.time_scale = 1
