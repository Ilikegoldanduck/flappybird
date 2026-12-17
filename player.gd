extends CharacterBody2D

signal died

const SPEED = 250.0
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var timeSpent = 1

var started = false

var alive = true

func die() -> void:
	timeSpent = 1
	alive = false
	died.emit()

func _physics_process(delta: float) -> void:
	timeSpent += delta
	
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		
	if not started:
		return
		
	velocity.x = (SPEED * log(timeSpent) / log(5))
	velocity.y += GRAVITY * delta
	
	move_and_slide()
	
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		die()
		
