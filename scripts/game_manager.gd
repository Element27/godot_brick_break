extends Node

var score = 0
var level = 1

func addScore(point):
	score += point


func _process(delta):
	$text/score.text = str(score)
	$text/level.text = "Level: " + str(level)
