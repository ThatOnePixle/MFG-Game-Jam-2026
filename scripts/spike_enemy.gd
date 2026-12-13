extends CharacterBody2D

#the spike enemy runs between walls/drops but is affected by gravity
#in case of knockback by the player
#only its spikes harm the player


var damage_boost: float = 1.0 # higher difficulty = higher boost
var speed_boost: float = 1.0 # same as above
var direction = 1 # the enemy faces right initially
var chase = false # the enemy doesnt chase the player immediately
var health = 100

const SPEED = 300
const DAMAGE = 20

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_ground_right: RayCast2D = $RayCastGroundRight
@onready var ray_cast_ground_left: RayCast2D = $RayCastGroundLeft
@onready var hurt: AudioStreamPlayer2D = $hurt


func _damage_taken(damage):
	hurt.play()
	health -= damage

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Signal_global.hurt_player.emit(DAMAGE * damage_boost)


func _physics_process(delta: float) -> void:
	if health <= 0:
		queue_free()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	#check for collisions(triggers a turn)
	if ray_cast_right.is_colliding() or (! ray_cast_ground_right.is_colliding()):
		direction = -1
		animated_sprite.flip_h = true
		chase = false # no chase if it's been blocked off
		
	if ray_cast_left.is_colliding() or (! ray_cast_ground_left.is_colliding()):
		direction = 1
		animated_sprite.flip_h = false
		chase = false

	if (%player.global_position - global_position).length() < 400:
		chase = true
		
	#if there's a chase then direction changes to get the player
	if chase == true:
		#check if player is to the right or left
		if %player.global_position.x > global_position.x:
			direction = 1
			animated_sprite.flip_h = false
			
		elif %player.global_position.x < global_position.x:
			direction = -1
			animated_sprite.flip_h = true
			
		else:# if player is directly above enemy
			pass 
		
	#left to right movement only happens on the ground
	if is_on_floor():
		if direction != 0:
			velocity.x = direction * SPEED * speed_boost
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
