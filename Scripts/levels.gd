extends Node2D

@onready var startMusic = $"UI/Music Manager/music start"
@onready var midMusic = $"UI/Music Manager/music mid"
@onready var pauseMenu = $"UI/Pause Menu"
var paused = false

func _ready() -> void:
	startMusic.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pause()

func pause():
	if paused:
		pauseMenu.hide()
		Engine.time_scale = 1
	else:
		pauseMenu.show()
		Engine.time_scale = 0
	
	paused = !paused
	
func _on_music_start_finished() -> void:
	midMusic.play()
