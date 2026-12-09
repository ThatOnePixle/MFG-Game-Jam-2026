extends CharacterBody2D

#the spike enemy runs between walls/drops but is affected by gravity
#in case of knockback by the player

var speed_boost: float = 1.0 # higher difficulty = higher boost
var direction = -1 # the enemy faces left initially
const JUMP_VELOCITY = -400.0
const speed = 220

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_ground_right: RayCast2D = $RayCastGroundRight
@onready var ray_cast_ground_left: RayCast2D = $RayCastGroundLeft


func _physics_process(delta: float) -> void:

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	#check for collisions(triggers a turn)
	if ray_cast_right.is_colliding() or (! ray_cast_ground_right.is_colliding()):
		direction = -1
		animated_sprite.flip_h = false
		
	if ray_cast_left.is_colliding() or (! ray_cast_ground_left.is_colliding()):
		direction = 1
		animated_sprite.flip_h = true
	
	#left to right movement
	if direction != 0:
		velocity.x = direction * speed * speed_boost
	else:
		velocity.x = move_toward(velocity.x, 0, speed) # gradual slow down

	move_and_slide()
