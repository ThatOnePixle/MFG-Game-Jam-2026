extends Area2D

var triggered := false

func _on_body_entered(body: Node2D) -> void:
	if triggered or body != %player:
		return
		
	
	triggered = true
	
	$"../UI/Music Manager/music start".volume_db = -20
	$"../UI/Music Manager/music mid".volume_db = -20
	
	$winSfx.play()
	body.set_physics_process(false)
	await get_tree().create_timer(1).timeout
	$"../UI/Win Screen/AnimationPlayer".play("fly in")
	
