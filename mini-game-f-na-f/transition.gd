extends Area2D

@export var scene_number = "res://Scene2.tscn"

@export var spawn_pos = Vector2(30, 160)

func _on_body_entered(body: Node2D) -> void:
	print("Переход на ", scene_number)
	if body.name == "Player":
		game_state.spawn_pos_memory = $Player.global_position
		get_tree().call_deferred("change_scene_to_file", (scene_number))
		
