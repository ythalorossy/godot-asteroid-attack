extends Node

signal score_changed(new_score: int)

var score: int = 0:
	get:
		return score
	set(value):
		score = max(value, 0)
		score_changed.emit(score)

func add(points: int) -> void:
	score += points
