extends Area2D


const SPEED: float = 100.0

func _process(delta):
	position.y += SPEED * delta

	if position.y > get_viewport_rect().size.y:
		queue_free()
