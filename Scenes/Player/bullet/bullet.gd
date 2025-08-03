class_name Bullet
extends Area2D

const SPEED: float = 2000.0
const RANGE: float = 4000.0

var travelled_distance: float = 0.0

func _physics_process(delta: float) -> void:
	var direction := Vector2.UP.rotated(rotation)
	position += direction * SPEED * delta
	travelled_distance += SPEED * delta
	if travelled_distance > RANGE:
		queue_free()
