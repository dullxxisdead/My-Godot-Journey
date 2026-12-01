extends CharacterBody2D

@export var speed = 30

@export var runspeed = 60

@export var fixedspeed = 30

func _ready() -> void:
	$AnimatedSprite2D.flip_h = true
	global_position = game_state.spawn_pos_memory

func _process(delta: float) -> void:
	footsteps_on_walking()

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Run"):
		speed = runspeed
		$AnimatedSprite2D.speed_scale = 1.5
	else:
		speed = fixedspeed
		$AnimatedSprite2D.speed_scale = 1
	
	
	if Input.is_action_pressed("Left"):
		velocity.x = -speed
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("walk")
		
	elif Input.is_action_pressed("Right"):
		velocity.x = speed
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("walk")
	else:
		velocity.x = 0
	
	
	if Input.is_action_pressed("Up"):
		velocity.y = -speed
		$AnimatedSprite2D.play("walk")
	elif Input.is_action_pressed("Down"):
		velocity.y = speed
		$AnimatedSprite2D.play("walk")
	else:
		velocity.y = 0
	
	if velocity.x == 0 and velocity.y == 0:
		$AnimatedSprite2D.play("idle")
	
	velocity = velocity.normalized() * speed
	move_and_slide()

func footsteps_on_walking():
	if $Footsteps.playing == true:
			return
	elif not velocity.x == 0 or not velocity.y == 0:
		$Footsteps.play()


func _on_area_2d_area_entered(area: Area2D) -> void:
	$Label.show()


func _on_area_2d_area_exited(area: Area2D) -> void:
	$Label.hide()
