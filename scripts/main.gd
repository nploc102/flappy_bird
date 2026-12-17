extends Node2D

@export var pipe_scene: PackedScene

@onready var score_label = $CanvasLayer/ScoreLabel
@onready var bird = $Bird
@onready var pipe_timer = $PipeTimer

var score = 0
var game_over = false

func _on_pipe_timer_timeout():
	if game_over:
		return

	var pipe = pipe_scene.instantiate()
	var random_y = randf_range(200, 440)
	pipe.position = Vector2(540, random_y)

	pipe.hit.connect(_on_game_over)
	pipe.scored.connect(_on_score)

	add_child(pipe)

func _on_score():
	score += 1
	score_label.text = str(score)

func _on_game_over():
	if game_over:
		return
	game_over = true
	bird.die()
	pipe_timer.stop()
	for child in get_children():
		if child is Area2D:
			child.set_process(false)

func _unhandled_input(event):
	if game_over and (event.is_action_pressed("ui_accept") or event.is_action_pressed("jump")):
		get_tree().reload_current_scene()
