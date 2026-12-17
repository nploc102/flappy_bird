extends CharacterBody2D

const GRAVITY = 1000.0
const JUMP_FORCE = -380.0

var died = false

func _physics_process(delta):
	if died:
		return

	velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_FORCE

	rotation = clamp(velocity.y / 600.0, -0.5, 1.2)

	move_and_slide()

func die():
	died = true
