extends CharacterBody2D
@onready var sound: AudioStreamPlayer = $sound


const SPEED = 300.

func _ready() -> void:
	sound.play()


	velocity.x = SPEED
	
	
func _physics_process(delta: float) -> void:


	

	move_and_slide()
