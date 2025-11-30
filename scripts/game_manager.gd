extends Node

var score = 0
var high_score = 0

signal score_changed(new_score)
signal high_score_changed(new_score)

func reset_score() -> void:
	if score > high_score:
		high_score = score
		emit_signal("high_score_changed", high_score)
	score = 0
	emit_signal("score_changed", score)


func add_point():
	score += 1
	emit_signal("score_changed", score)
