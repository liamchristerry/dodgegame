extends Node

const SavePath := "user://save.json"
var GameDict: Dictionary

func _ready():
	Events.SaveGame.connect(_on_save_game)
	Events.LoadGame.connect(_on_load_game)
	Events.UpdateGameDictionary.connect(_on_update_game_dict)
	Events.CreateGameDictionary.connect(_on_create_game_dict)
	Events.LoadLevel.connect(_on_level_load)

func _on_save_game():
	var SaveInJSON = JSON.stringify(GameDict)
	var AccessSave := FileAccess.open(SavePath, FileAccess.WRITE)
	AccessSave.store_line(SaveInJSON)
	AccessSave.close()
	print_debug("Save File Created")
	
func _on_load_game():
	if not FileAccess.file_exists(SavePath):
		print_debug("Cant find Save file")
		return
	var AccessSave := FileAccess.open(SavePath, FileAccess.READ)
	var SaveInJSON := AccessSave.get_line()
	AccessSave.close()
	GameDict = JSON.parse_string(SaveInJSON)
	print_debug(GameDict)
	_on_level_load()
	
func _on_update_game_dict(key, value):
	GameDict[key] = value # using the [] since trying to use GameDict.key fails
	print_debug(GameDict)

#create a base dictionary for new games. Plus creates all the keys needed
func _on_create_game_dict():
	GameDict = {"PlayerName": "", "PlayerSprite": "", "PlayerHealth": 3, "Diamonds": 0, "GateKey": 0, "CurrentLevel": 1, "CurrentStage": 1}
	print_debug(GameDict)
	
func _on_level_load():
	if GameDict.CurrentLevel == 1:
		print_debug("Load Level 1")
		get_tree().change_scene_to_file("res://Scene/Levels/level1.tscn")
	elif GameDict.CurrentLevel == 2:
		print_debug("Load Level 2")
		get_tree().change_scene_to_file("res://Scene/Levels/level2.tscn")

