extends Node2D

func _physics_process(delta: float) -> void:
	if game_state.key1_on_player == true:
		$Sprite2D.show()
	else: 
		$Sprite2D.hide()
