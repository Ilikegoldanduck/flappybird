extends Node2D

const icicles_scene = preload("res://scenes/icicles.tscn")

const SPACING = 450.0

const SPAWN_AHEAD = 1500.0

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_icicle_x = 900.0

var icicle_list = []

@onready var player = $player
@onready var borders = $Borders

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	add_child(icicles)
	icicle_list.append(icicles)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	borders.position.x = player.position.x
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING
