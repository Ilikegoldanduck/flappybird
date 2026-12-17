extends CharacterBody2D

signal died

const SPEED = 250.0
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var started = false

var alive = true	

func die() -> void:
	alive = false
	died.emit()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		
	if not started:
		return
		
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		die()
		
