extends CharacterBody2D

#the spider enemy waits 0.5 sec then jumps towards the player

@onready var shape_cast: ShapeCast2D = $ShapeCast2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var area: Area2D = $Area2D
@onready var hurt: AudioStreamPlayer2D = $hurt
@onready var jump: AudioStreamPlayer2D = $jump


const DAMAGE = 150
const SPEED = 500

var health = 75
var damage_boost = 1
var speed_boost  = 1
var t = 0.0 # for curve calculations
var p0 = Vector2(0,0) # enemy pos for curve
var p2 = Vector2(0,0) # player pos for curve
var is_jumping = false
#the peak point of the arc will be in the middle of the x coordinates and 50 pixels above the player
var peak = Vector2(0,0)
	

func _damage_taken(damage):
	hurt.play()
	health -= damage

func bezier_curve(p0: Vector2, p1: Vector2, p2: Vector2, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	var r: Vector2 = q0.lerp(q1, t)
	return r


func _physics_process(delta: float) -> void:
	if health <= 0: # delete the node once it dies
		queue_free()
	
	if %player.position.x - position.x < 0:
		animated_sprite.flip_h = false
	elif %player.global_position.x - global_position.x > 0:
		animated_sprite.flip_h = true
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		velocity.x = 0 # no sliding after landing
		animated_sprite.play("idle")
		if $Timer.is_stopped()  and is_jumping  == false:
			$Timer.start()
	
	#handle jumps
	if is_jumping:
		
		if t > 1: # jump is over
			is_jumping = false
			
		else:
				animated_sprite.play("aerial")
				t += delta
				if global_position.y > %player.global_position.y: # only do this if below the player
					#get the point on the curve enemy should reach
					var point = bezier_curve(p0, peak, p2, t)
				
					velocity = (point - global_position).normalized() # so we can apply our own speed
					velocity *= SPEED * speed_boost
				else:
					is_jumping = false
				
			
			
			
	move_and_slide()

#when spider will jump
func _on_timer_timeout() -> void:
	if shape_cast.is_colliding() or (not is_on_floor()): # no jump if something on top (like player)
		$Timer.start()
	else:
		jump.play()
		animated_sprite.play("jump and land")
		t = 0 #reset it so jumps work
		is_jumping = true
		$Timer.stop() # wait til jumps over to start again
		peak = Vector2((global_position.x + %player.global_position.x)/2, %player.global_position.y - 100)
		p0 = global_position
		p2 = %player.global_position


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Signal_global.hurt_player.emit(DAMAGE * damage_boost)
		health = 0
