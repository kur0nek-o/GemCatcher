extends Area2D


signal gem_off_the_screen

const SPEED: float = 100.0


func _process(delta):
	position.y += SPEED * delta

	if position.y > get_viewport_rect().size.y:
		emit_signal("gem_off_the_screen")
		_die()

func _die() -> void:
	set_process(false)
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.name == 'Paddle':
		_die()
