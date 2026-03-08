extends CanvasLayer

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED

func _on_main_menu_pressed():
	get_tree().change_scene_to_file("res://Scene/UI/mainmenu.tscn")


func _on_resume_pressed():
	get_tree().paused = false
	self.visible = false
