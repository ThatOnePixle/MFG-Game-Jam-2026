extends CharacterBody2D

@onready var blast: AudioStreamPlayer2D = $blast

const SPEED = 400
const DAMAGE = 15

#no speed boost for projectile

var damage_boost = 1.0

var dir : float
var Position : Vector2
var Rotation : float
var z : int

func _ready() -> void:
	global_position = Position
	global_rotation = Rotation
	z_index = z
	blast.play()

func _physics_process(_delta: float) -> void:
	velocity = Vector2(SPEED,0).rotated(dir)#movement is directly to the right then rotated by how much is needed
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		damage_boost = DAMAGE * 1.2 ** (Global.diffLvl - 3)
		Signal_global.hurt_player.emit(DAMAGE * damage_boost)
		queue_free()
	else:
		queue_free()


func _on_timer_timeout() -> void:
	queue_free()
