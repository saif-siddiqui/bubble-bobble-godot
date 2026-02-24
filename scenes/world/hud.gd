extends CanvasLayer

@onready var game_over_label = $"GameOverLabel"
@onready var score_label = $ScoreLabel
@onready var lives_label = $LivesLabel

var score := 0
var game_over := false

func _ready():
	game_over_label.visible = false
	get_tree().paused = false


func _process(delta):
	# Restart only when game is over
	if game_over and Input.is_action_just_pressed("start"):
		get_tree().reload_current_scene()

	# Update lives
	var player = get_tree().get_first_node_in_group("player")
	if player:
		lives_label.text = "Lives: " + str(player.lives)


func add_score(amount: int):
	score += amount
	score_label.text = "Score: " + str(score)


func show_game_over():
	game_over = true
	game_over_label.visible = true
	get_tree().paused = true
