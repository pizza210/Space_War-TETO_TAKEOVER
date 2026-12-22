extends Node2D

const SPEED = 400
const BULLET = preload("res://bullet.tscn")
const ENEMY = preload("res://enemy.tscn")
var score = 0
var lives = 3
var over = false
var high_score = 0
const SAVE_PATH = ("user://save.json")

func _ready():
	load_high_score()
	spawn_wave()
	$GameStartSound.play()
func spawn_wave():
	for r in 2:
		for i in 4:
			var enemy = ENEMY.instantiate()
			enemy.position = Vector2(100 + i * 120, -60 - r * 80)
			add_child(enemy)
			enemy.hit.connect(add_score)
			enemy.escaped.connect(lose_life)

func _process(delta):
	if over:
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().reload_current_scene()
		return
	var dir = Input.get_axis("move_left","move_right")
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	$Ship.position.x += dir * SPEED * delta
	$Ship.position.x = clamp($Ship.position.x,50,1102)
	if Input.is_action_pressed("ui_accept") and $Timer.is_stopped():
		var bullet = BULLET.instantiate()
		bullet.position = $Ship.position + Vector2(0, -60)
		add_child(bullet)
		$Timer.start()
		$LaserSound.play()


func _on_wave_timer_timeout() -> void:
	spawn_wave()

func add_score():
	score += 10
	$CanvasLayer/ScoreLabel.text = "score: " + str(score)
	

func game_over():
	over = true
	$WaveTimer.stop()
	$CanvasLayer/GameOverLabel.show()
	if score > high_score:
		high_score = score
		save_high_score()
		$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)
	
func lose_life():
	if over:
		return
	lives -= 1
	$CanvasLayer/LivesLabel.text = "Lives: " + str(lives)
	$DeadSound.play()
	if lives == 0:
		game_over()

func save_high_score():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify({"high_score": high_score}))
	
func load_high_score():
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	high_score = int(data["high_score"])
	$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)
	
