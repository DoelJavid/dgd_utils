extends Node2D

@onready var _score_keeper := $ScoreKeeper
@onready var _score_display := %ScoreDisplay
@onready var _hiscore_display := %HiscoreDisplay

func _ready() -> void:
	ScoreKeeper.load_hiscore()
	update_score_display()
	update_hiscore_display()
	print("Score keeper initialized")

func _on_add_score_pressed() -> void:
	_score_keeper.score += 10
	update_score_display()
	update_hiscore_display()
	print("Added 10 points to score")

func _on_reset_score_pressed() -> void:
	_score_keeper.score = 0
	update_score_display()
	print("Score reset")

func _on_save_score_pressed() -> void:
	ScoreKeeper.save_hiscore()
	print("Hiscore saved")

func _on_clear_hiscore_pressed() -> void:
	_score_keeper.score = 0
	ScoreKeeper.hiscore = 0
	ScoreKeeper.save_hiscore()
	update_score_display()
	update_hiscore_display()
	print("Hiscore and score cleared")

func update_score_display() -> void:
	_score_display.text = "Score\n" + str(_score_keeper.score)

func update_hiscore_display() -> void:
	_hiscore_display.text = "Hiscore\n" + str(ScoreKeeper.hiscore)
