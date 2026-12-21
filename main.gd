extends Node2D

const SPEED = 400
const BULLET = preload("res://bullet.tscn")
func _process(delta):
	var dir = Input.get_axis("ui_left","ui_right")
	$Ship.position.x += dir * SPEED * delta
	$Ship.position.x = clamp($Ship.position.x,50,1102)
	if Input.is_action_pressed("ui_accept") and $Timer.is_stopped():
		var bullet = BULLET.instantiate()
		bullet.position = $Ship.position + Vector2(0, -60)
		add_child(bullet)
		$Timer.start()
