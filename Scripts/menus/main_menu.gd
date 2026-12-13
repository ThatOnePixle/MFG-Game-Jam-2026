extends Control

@onready var buttonSfx = $"button click sfx"
@onready var titleAnimation = $title/AnimationPlayer
@onready var levelSelectAnimation = $"level section/AnimationPlayer"
@onready var backgroundAnimation = $Background/AnimationPlayer
@onready var startMusic = $"Music Manager/music start"
@onready var midMusic = $"Music Manager/music mid"

func _on_quit_pressed() -> void:
	buttonSfx.play()
	get_tree().quit()

func _on_start_pressed() -> void:
	buttonSfx.play()
	titleAnimation.play("fade away")
	await get_tree().create_timer(1.2).timeout
	levelSelectAnimation.play("fly in")

func _ready() -> void:
	startMusic.play()
	
	var level_num := 1
	
	# Loop through Row1, Row2, Row3, Row4
	for row in $"level section".get_children():
		# Loop through each button inside the row
		for button in row.get_children():
			if button is BaseButton:
				# Bind the current level number to the pressed signal
				button.pressed.connect(_on_level_button_pressed.bind(level_num))
				level_num += 1

func _on_level_button_pressed(level_num: int) -> void:
	Global.diffLvl = level_num
	Global.currentLevel = level_num
	PalletManager.set_palette_by_name(str(Global.diffLvl))
	
	buttonSfx.play()
	var scene_path := "res://Scenes/Levels/level_" + str(level_num) + ".tscn"
	get_tree().change_scene_to_file(scene_path)


func _on_back_to_main_menu_pressed() -> void:
	buttonSfx.play()
	levelSelectAnimation.play_backwards("fly in")
	await get_tree().create_timer(1.2).timeout
	titleAnimation.play_backwards("fade away")


func _on_music_start_finished() -> void:
	midMusic.play()
