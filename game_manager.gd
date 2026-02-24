extends Node
class_name GlobalGameManager

var score: int = 0

func add_score(amount: int):
	score += amount
	print("Score:", score)
