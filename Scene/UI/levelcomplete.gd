extends Control


func _on_button_pressed():
	if Utility.GameDict.CurrentLevel == 2:
		get_tree().change_scene_to_file("res://Scene/Levels/level2.tscn")
	elif Utility.GameDict.CurrentLevel == 3:
		$Button.text = "Main Menu"
		$Label2.text = "Thank you for playing"
