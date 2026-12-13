extends CharacterBody2D

#the spike enemy runs between walls/drops but is affected by gravity
#in case of knockback by the player
#only its spikes harm the player

var direction = 1
var damage_boost: float = 1.0 # higher difficulty = higher boost
var speed_boost: float = 1.0 # same as above
var health = 100

const SPEED = 100
const DAMAGE = 25

@onready var hitbox_offset = abs($Area2D.position.x)
@onready var flip: Node2D = $"flipped by scale"
@onready var ray_cast: RayCast2D = $"flipped by scale/RayCast"
@onready var ray_cast_ground: RayCast2D = $"flipped by scale/RayCastGround"
@onready var hurt: AudioStreamPlayer2D = $hurt


func _damage_taken(damage):
	hurt.play()
	health -= damage

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		damage_boost =  DAMAGE * 1.2 ** (Global.diffLvl - 3)
		Signal_global.hurt_player.emit(DAMAGE * damage_boost)


func _physics_process(delta: float) -> void:
	if health <= 0:
		queue_free()
	speed_boost = SPEED * 1.2 ** (Global.diffLvl - 3)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	#check for collisions(triggers a turn)
	if ray_cast.is_colliding() or (! ray_cast_ground.is_colliding()):
		flip.scale.x *= -1
		direction *= -1
		$Area2D.position.x  = hitbox_offset * direction
		
	#left to right movement only happens on the ground
	if is_on_floor():
		velocity.x = direction * SPEED * speed_boost

	move_and_slide()


func _on_timer_timeout() -> void:
		flip.scale.x *= -1
		direction *= -1
		$Area2D.position.x  = hitbox_offset * direction
