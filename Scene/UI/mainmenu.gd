extends Control

const SavePath := "user://save.json"


func _ready():
	$LoadSave.visible = false
	_on_check_for_save()
	#Events.emit_signal("CreateGameDictionary") #for testing to see how I can load a level
	#Events.emit_signal("LoadLevel", 1, 1)# For testing and the line above is needed

func _process(delta):
	pass

func _on_check_for_save():
	if FileAccess.file_exists(SavePath):
		print_debug("Save File Found")
		$LoadSave.visible = true

func _on_start_game_pressed():
	Events.emit_signal("CreateGameDictionary")
	get_tree().change_scene_to_file("res://Scene/Levels/level1.tscn")

func _on_load_level_pressed():
	get_tree().change_scene_to_file("res://Scene/UI/levelmenu.tscn")

func _on_load_save_pressed():
	Events.emit_signal("LoadGame")
