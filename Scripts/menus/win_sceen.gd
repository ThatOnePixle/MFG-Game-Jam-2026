extends Control

@onready var main = $"../../"

func _on_back_to_main_menu_pressed() -> void:
	Engine.time_scale = 1
	$buttonSfx.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/main menu.tscn")


func _on_next_level_pressed() -> void:
	Engine.time_scale = 1
	Global.currentLevel += 1
	Global.diffLvl += Global.currentLevel
	PalletManager.set_palette_by_name(str(Global.diffLvl))
	
	$buttonSfx.play()
	var scene_path := "res://Scenes/Levels/level_" + str(Global.currentLevel) + ".tscn"
	get_tree().change_scene_to_file(scene_path)
