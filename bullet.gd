extends Area2D

const SPEED = 700

func _process(delta):
	position.y -= SPEED * delta
	if position.y < -30:
		queue_free()
