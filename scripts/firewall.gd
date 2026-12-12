extends StaticBody2D

signal hurt_player(damage)

const DAMAGE = 300

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		hurt_player.emit(DAMAGE)
		queue_free()
		
