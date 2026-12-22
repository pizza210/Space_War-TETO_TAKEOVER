extends Area2D

signal hit
signal escaped

const SPEED = 200

func _process(delta):
	position.y += SPEED * delta
	if position.y > 970:
		escaped.emit()
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	$CollisionShape2D.set_deferred("disabled", true)
	hit.emit()
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.8, 1.8), 0.3)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
