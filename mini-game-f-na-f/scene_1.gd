extends Node2D

func _process(delta: float) -> void:
	if $RainAmbient.playing == false:
		$RainAmbient.play()
