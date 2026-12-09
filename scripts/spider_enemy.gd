extends CharacterBody2D

#the spider enemy waits a bit then jumps towards the
#player (rough direction)

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# move the spider
	#velocity.x = direction * SPEED
	#velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_timer_timeout() -> void:
	pass # Replace with function body.
