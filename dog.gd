extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var game: Node2D = $".."

const STEAK = preload("res://steak.tscn")
var direction = 0

func find_dir(_delta: float):
	var root_children = get_tree()
	for child in root_children:
# Check if the child is a Node2D
		if child is Node2D:
			if child.name == "steak":
				print("??!!")
				if STEAK.position.x >= position.x:
					direction == -1
					print(direction)
				if STEAK.position.x <= position.x:
					direction == 1
					print(direction)
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

		move_and_slide()

func _process(delta: float ) -> void:
	var root_children = game.get_tree().get_root().get_children()
	for child in root_children:
		if child is Node2D:
			if child.name == "find":
				print("!!")
				velocity.x == delta * SPEED * find_dir(direction)
