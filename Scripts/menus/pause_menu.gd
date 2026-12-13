extends Control

@onready var main = $"../../"

func _ready() -> void:
	var atlas := $"VBoxContainer/level name".texture as AtlasTexture
	if atlas:
		atlas.region.position.x = (Global.currentLevel - 1) * 60
	

func _on_resume_pressed() -> void:
	$buttonSfx.play()
	main.pause()


func _on_back_to_main_menu_pressed() -> void:
	main.pause()
	get_tree().change_scene_to_file("res://Scenes/Menus/main menu.tscn")
