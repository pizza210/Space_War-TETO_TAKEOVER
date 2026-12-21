extends Area2D

const SPEED = 100

func _process(delta):
	position.y += SPEED * delta
	if position.y > 1000:
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.8, 1.8), 0.3)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
