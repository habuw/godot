extends CharacterBody2D

@export var speed: float = 240.0
@export var jump_velocity: float = -420.0
@export var gravity: float = 1200.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	var input_axis := Input.get_axis("move_left", "move_right")
	if input_axis != 0.0:
		velocity.x = input_axis * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
