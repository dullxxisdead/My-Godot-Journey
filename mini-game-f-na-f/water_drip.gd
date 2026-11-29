extends Node2D

func _ready() -> void:
	$Timer.start(randf_range(0, 3))

func _on_timer_timeout() -> void:
	$CPUParticles2D.emitting = true
	$Timer.start(randf_range(0, 3))
