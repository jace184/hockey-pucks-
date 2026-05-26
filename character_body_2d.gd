extends CharacterBody2D

const SPEED = 1000.0
const JUMP_VELOCITY = -700.0
@onready var jump_sound: AudioStreamPlayer = $"jump sound"
@onready var backround_sound: AudioStreamPlayer = $"backround sound"
@onready var walking_sound: AudioStreamPlayer = $"walking sound"



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
	backround_sound.play()
	
