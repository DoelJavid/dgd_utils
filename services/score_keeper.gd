class_name ScoreKeeper
extends Node
## A utility class that manages score and also saves hiscores.
## [br]
## All methods of this class are static, allowing you to use all methods
## globally.

## The key used when saving hiscores
const HISCORE_KEY: String = "_GLOBAL_HISCORE_"

static var hiscore: int = 0 ## The highest score of all score keepers.

var score: int = 0: ## The total score within this score keeper.
	get():
		return score
	set(new_score):
		score = new_score
		hiscore = maxi(score, hiscore)

## Saves the current hiscore.
## [br]
## This will create a new file [code]"user://scores.save"[/code], or overwrites
## it if it already exists.
static func save_hiscore() -> void:
	var save_data := FileAccess.open("user://scores.save", FileAccess.WRITE)
	if not save_data:
		printerr(error_string(FileAccess.get_open_error()))
		return
	
	var hiscore_json := {HISCORE_KEY: hiscore}
	save_data.store_string(JSON.stringify(hiscore_json))

## Attempts to read the file [code]"user://scores.save"[/code] and loads the
## currently saved hiscore.
static func load_hiscore() -> void:
	if not FileAccess.file_exists("user://scores.save"):
		push_warning("Hiscore not found!")
		return
	
	var save_data := FileAccess.open("user://scores.save", FileAccess.READ)
	if not save_data:
		printerr(error_string(FileAccess.get_open_error()))
		return
	
	var json_string := save_data.get_as_text()
	var json_data = JSON.parse_string(json_string)
	if json_data is Dictionary:
		var loaded_hiscore = json_data.get("_GLOBAL_HISCORE_")
		
		# Apparently, Godot will read integers as floats instead.
		if loaded_hiscore and (loaded_hiscore is int or loaded_hiscore is float):
			hiscore = int(loaded_hiscore)
