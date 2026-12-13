extends CharacterBody2D

@onready var player: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree
var state_machine
var can_slide = true
var sliding: bool = false
var can_move: bool
const SLIDE_SPEED = 1000.0
const SPEED = 300.0
const JUMP_VELOCITY = -500.0
@onready var cooldown: Timer = $sliding_cooldown
@onready var able_slide: Timer = $can_slide
@onready var slide: CollisionShape2D = $slide
@onready var ground: CollisionShape2D = $ground
@onready var jumpsound: AudioStreamPlayer = $jumpsound
@onready var fallingsound: AudioStreamPlayer = $fallingsound

func _ready() -> void:
	state_machine = animation_tree["parameters/playback"]
	slide.disabled = true
	ground.disabled = false
	can_move = true


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("attack"):
		can_move = false
		await get_tree().create_timer(0.23).timeout
		can_move = true
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() :
		velocity.y = JUMP_VELOCITY
		jumpsound.play()
	if Input.is_action_just_pressed("slide") and can_slide :
		sliding = true
		can_slide = false
		slide.disabled = false
		ground.disabled = true
		cooldown.start()
		able_slide.start()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction and can_move == true :
		if sliding and  is_on_floor() :
			velocity.x = direction * SLIDE_SPEED

		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	animations()

func animations():
	if can_move == false:
		state_machine.travel("attack")
	if velocity.x != 0:
		if sliding:
			state_machine.travel("slide")
		else:
			state_machine.travel("run")
		if velocity.x <= 0:
			player.flip_h = true
		elif velocity.x >= 0:
			player.flip_h = false
	elif velocity.x == 0 and can_move:
		state_machine.travel("idle")
	if not is_on_floor():
		if velocity.y < 0 and can_move:
			state_machine.travel("jump")
		elif velocity.y > 0 and can_move:
			fallingsound.play()
			state_machine.travel("fall")
func _on_sliding_cooldown_timeout() -> void:
	sliding = false
	slide.disabled = true
	ground.disabled = false


func _on_can_slide_timeout() -> void:
	can_slide = true
