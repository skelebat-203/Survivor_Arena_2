extends Node3D

@onready var score: Label = %score
@onready var time: Label = %time

var player_score: int = 0
var start_time: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_time = Time.get_ticks_msec()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var seconds = (Time.get_ticks_msec() - start_time) / 1000.0
	time.text = "%.1f" % seconds

func increase_score():
	player_score += 1
	score.text = "Score: " + str(player_score)

func _on_mob_spawner_3d_mob_spawned(mob: Variant) -> void:
	mob.died.connect(increase_score)
