extends Node

var OpenGate = load("res://art/Tiles/platformPack_tile057.png")
var BlueGate = load("res://art/Tiles/platformPack_tile058.png")
@export var PlayerScene: PackedScene 
var PlayerLocation

func _input(event):
	if event.is_action_pressed("space"):
		get_tree().paused = true
		$pause.visible = true
		

func _ready():
	Events.CollectGateKey.connect(_on_open_gate)
	_on_start_game()
	#$pause.visible = false
	var music_stream = load("res://art/Music/02 - Overworld (Alt Version) - Loop Version - 8-Bit Legend - Lufus.wav")
	Musicplayer.play_music(music_stream)
	
	
func _on_start_game():
	# create an emptry Dictionary when new game is created.Only need to created when starting a new campaign
	#Changed this so when the start campaign button is hit, that creates the gamedict since if I have a HUD
	#it messing with the order. Creates a dictioary with just Diamonds 
	#if not Utility.GameDict:
		#Events.emit_signal("CreateGameDictionary")
	_on_player_load_location()

#when the player is loaded based on the GameDict. This triggers the checkpoint on body that then sets the camera location
func _on_player_load_location():
	if Utility.GameDict.CurrentStage == 1:
		PlayerLocation = get_node("Start")
		_on_player_load()
	elif  Utility.GameDict.CurrentStage == 2:
		PlayerLocation = get_node("Checkpoint1")
		_on_player_load()
	elif Utility.GameDict.CurrentStage == 3:
		PlayerLocation = get_node("Checkpoint2")
		_on_player_load()

func _on_player_load():
	var Player = PlayerScene.instantiate()
	Player.position = PlayerLocation.position
	add_child(Player)

func _on_level_name():
	# Should not be needed since the dictionary is created with saying player is on level 1
	var key := "CurrentLevel"
	var value := 1
	Events.emit_signal("UpdateGameDictionary", key, value)

func _on_checkpoint_1_body_entered(body):
	Events.emit_signal("CheckPoint1")
	Events.emit_signal("UpdateGameDictionary", "CurrentStage", 2)
	Events.emit_signal("SaveGame")
	$Checkpoint1/StaticBody2D2.collision_layer = 1
	$Checkpoint1/Sprite2D.texture = OpenGate

func _on_checkpoint_2_body_entered(body):
	Events.emit_signal("CheckPoint2")
	Events.emit_signal("UpdateGameDictionary", "CurrentStage", 3)
	Events.emit_signal("SaveGame")
	$Checkpoint2/StaticBody2D2.collision_layer = 1
	$Checkpoint2/Sprite2D.texture = OpenGate

func _on_checkpoint_3_body_entered(body):
	Events.emit_signal("CheckPoint3")
	Events.emit_signal("UpdateGameDictionary", "CurrentStage", 1)
	Events.emit_signal("UpdateGameDictionary", "CurrentLevel", 2)
	Events.emit_signal("SaveGame")
	get_tree().change_scene_to_file("res://Scene/UI/levelcomplete.tscn")

	
func _on_open_gate():
	#to allow player to enter gate
	if Utility.GameDict.CurrentStage == 1:
		$Checkpoint1/Sprite2D.texture = OpenGate
		$Checkpoint1/StaticBody2D.collision_layer = 32
	elif Utility.GameDict.CurrentStage == 2:
		$Checkpoint2/Sprite2D.texture = OpenGate
		$Checkpoint2/StaticBody2D.collision_layer = 32
	elif Utility.GameDict.CurrentStage == 3:
		$Checkpoint3/Sprite2D.texture = OpenGate
		$Checkpoint3/StaticBody2D.collision_layer = 32
	
func _on_checkpoint_1_body_exited(body):
	#closes the gate behind player
	$Checkpoint1/Sprite2D.texture = BlueGate
	$Checkpoint1/StaticBody2D.collision_layer = 1

func _on_checkpoint_2_body_exited(body):
	$Checkpoint2/Sprite2D.texture = BlueGate
	$Checkpoint2/StaticBody2D.collision_layer = 1
