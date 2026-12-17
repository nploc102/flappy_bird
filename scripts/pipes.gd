extends Area2D

signal hit
signal scored

const SPEED = 180.0

func _process(delta):
	position.x -= SPEED * delta
	if position.x < -100:
		queue_free()

func _on_body_entered(body):
	if body.name == "Bird":
		hit.emit()

func _on_score_area_body_entered(body):
	if body.name == "Bird":
		scored.emit()
