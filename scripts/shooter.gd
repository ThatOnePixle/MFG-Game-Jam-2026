extends StaticBody2D

@onready var main = get_tree().get_current_scene()
@onready var projectile = load("res://scenes/projectile.tscn")

func shoot():
	var new_bullet = projectile.instantiate()
	new_bullet.dir = global_rotation
	new_bullet.Position = global_position
	new_bullet.Rotation = global_rotation
	new_bullet.z = z_index - 1
	main.add_child.call_deferred(new_bullet)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if (%player.global_position - global_position).length() < 700:
		look_at(%player.global_position)
		


func _on_timer_timeout() -> void:
	if (%player.global_position - global_position).length() < 700:
		shoot()
