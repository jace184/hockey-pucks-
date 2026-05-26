extends CharacterBody2D
@onready var beep: AudioStreamPlayer = $beep



const SPEED = 200.

func _ready() -> void:
	


	velocity.x = SPEED
	
	
func _physics_process(delta: float) -> void:


	

	move_and_slide()
