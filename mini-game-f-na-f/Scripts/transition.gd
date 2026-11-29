extends Area2D

@export var scene_number = "res://Scenes/Scene2.tscn"

@export var spawn_pos = Vector2(293, 163)

func _on_body_entered(body: Node2D) -> void:
	print("Переход на ", scene_number)
	if body.name == "Player":
		game_state.spawn_pos_memory = spawn_pos
		print("Сохранённые координаты: ", game_state.spawn_pos_memory)
		get_tree().call_deferred("change_scene_to_file", (scene_number))
		
