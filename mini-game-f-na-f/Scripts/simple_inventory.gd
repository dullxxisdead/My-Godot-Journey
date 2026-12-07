extends Node2D

func _physics_process(delta: float) -> void:
	if game_state.key1_on_player == true:
		$Sprite2D.show()
	if game_state.door1_opened == true:
		queue_free()
