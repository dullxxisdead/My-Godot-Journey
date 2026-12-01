extends Node2D

func _physics_process(delta: float) -> void:
	if game_state.key1_on_floor == false:
		$Sprite2D.hide()
		$Area2D/CollisionShape2D.disabled = true
