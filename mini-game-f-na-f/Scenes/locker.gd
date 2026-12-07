extends Node2D

func _physics_process(delta: float) -> void:
	if game_state.door1_opened == true:
		$Locked.hide()
		$Unlocked.show()
		$BlockWall/BlockWallCollision.disabled = true
		game_state.key1_on_player = false
