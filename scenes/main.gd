extends Node2D

const icicles_scene = preload("res://scenes/icicles.tscn")

const SPACING = 450.0

const SPAWN_AHEAD = 1500.0

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_icicle_x = 900.0

var icicle_list = []

var score = 0
var game_over = false
var can_restart = false

@onready var player = $Node2D/Player
@onready var borders = $Borders
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel

func _on_scored() -> void:
	score += 1
	score_label.text = str(score)
	
func _on_player_died() -> void:
	game_over = true
	message_label.text = "Oh no!\nYou Died!\nPress 'Space' to Restart."
	message_label.show()
	await get_tree().create_timer(.5).timeout
	can_restart = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.died.connect(_on_player_died)

func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	icicles.scored.connect(_on_scored)
	add_child(icicles)
	icicle_list.append(icicles)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if player.started and not game_over:
		message_label.hide()
	borders.position.x = player.position.x
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING
	if icicle_list.size() > 0 and icicle_list[0].position.x < player.position.x - 1000.0:
		icicle_list.pop_front().queue_free()
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()
