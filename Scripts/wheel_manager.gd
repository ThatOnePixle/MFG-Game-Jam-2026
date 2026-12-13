extends Node

@onready var wheelSprite = $"Wheel Sprite"
@onready var palletManager = $"Pallet Manager"
@onready var speedUpText = $"Speed Up Text"
@onready var speedUpText = $"Speed Up Text"
@onready var spiningSfx = $"spining sfx"

func _ready() -> void:
		speedUpText.frame = 1
		loop()

func loop():
	await get_tree().create_timer(40).timeout
	increase_wheel()
	loop()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			increase_wheel()

func increase_wheel():
	if Global.diffLvl < 11:
		wheelSprite.play("spin")
		await get_tree().create_timer(1.0).timeout
		Global.diffLvl += 1
		spiningSfx.play()
		await get_tree().create_timer(1.0).timeout
		Global.diffLvl += 1
		spiningSfx.stop()
		wheelSprite.stop()
		wheelSprite.animation = "numbers"
		wheelSprite.frame = Global.diffLvl - 1
		speedUpText.play("flash")
		
		await get_tree().create_timer(0.2).timeout
		palletManager.set_palette_by_name(str(Global.diffLvl))
		PalletManager.set_palette_by_name(str(Global.diffLvl))
		await get_tree().create_timer(1.8).timeout
		
		speedUpText.stop()
		speedUpText.frame = 1
