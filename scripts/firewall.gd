extends StaticBody2D


const DAMAGE = 1000

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Signal_global.hurt_player.emit(DAMAGE)
		
