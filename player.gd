extends CharacterBody2D

@export var speed = 300
const SPEED = 300.0


func _physics_process(_delta):
	var direction = Vector2(Input.get_axis("move_left","move_right"), Input.get_axis("move_up","move_down"))
	print(direction)
	velocity = direction * speed
	
	move_and_slide()
