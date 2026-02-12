extends CharacterBody3D

@export var PLAYER_SPEED: float = 20

func _physics_process(delta):
	#Defines actions
	var velocity_movement = PLAYER_SPEED * Input.get_vector("left", "right", "forward", "backward")
	var velocity_height = PLAYER_SPEED * Input.get_vector("left", "right", "descend", "ascend")
	#
	match Input.is_action_pressed(""):
		"rotate_left":
			basis = basis.rotated(Vector3(0,0,1), TAU * delta)
		"rotate_right":
			basis = basis.rotated(Vector3(0,0,-1), TAU * delta)
		"rotate_up":
			basis = basis.rotated(Vector3(1,0,0), TAU * delta)
		"rotate_down":
			basis = basis.rotated(Vector3(-1,0,0), TAU * delta)
	#
	#if Input.is_action_just_pressed():
	#wdwdaeawd	PLAYER_SPEED += 1
	#Defines the velocity to let the racket know where to move.
	velocity = Vector3(velocity_movement.x, velocity_height.y, velocity_movement.y)
	#rotation = transform.rotated(velocity_rotation, PLAYER_SPEED)
	move_and_slide()
