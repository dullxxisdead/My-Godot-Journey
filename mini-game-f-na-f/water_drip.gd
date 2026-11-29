extends Node2D

func _on_timer_timeout() -> void:
	$CPUParticles2D.emitting = true
	$Timer.start(randf_range(1, 3))
