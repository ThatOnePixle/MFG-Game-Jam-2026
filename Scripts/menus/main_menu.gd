extends Control

@onready var buttonSfx = $"button click sfx"

func _on_quit_pressed() -> void:
	buttonSfx.play()
	get_tree().quit()

func _on_start_pressed() -> void:
	buttonSfx.play()
	$title/AnimationPlayer.play("fade away")
	await get_tree().create_timer(1.2).timeout
	$"level section/AnimationPlayer".play("fly in")

func _ready() -> void:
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
	buttonSfx.play()
	var scene_path := "res://Scenes/Levels/level_" + str(level_num) + ".tscn"
	get_tree().change_scene_to_file(scene_path)
