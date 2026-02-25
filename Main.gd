extends Node2D

@onready var spawn_timer = $SpawnTimer
@onready var score_label = $ScoreLabel

var block_scene = preload("res://Block.tscn")
var score = 0

func _ready():
    spawn_timer.timeout.connect(_on_spawn_timer_timeout)

func _process(delta):
    score += delta
    score_label.text = "Score: " + str(int(score))

func _on_spawn_timer_timeout():
    var block = block_scene.instantiate()
    block.position = Vector2(randi_range(50, 750), -50)
    add_child(block)