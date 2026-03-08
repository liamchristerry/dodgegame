extends Node


@export var PlayerScene: PackedScene 


func _ready():
	#pass # Replace with function body.
	var Player = PlayerScene.instantiate()
	var PlayerLocation = get_node("Start")
	Player.position = PlayerLocation.position
	add_child(Player)
	#var Checkpoint1 = get_node("Checkpoint1")
	#Checkpoint1.body_entered.connect(_code_body_entered)
	
	


func _process(delta):
	pass
	

func _code_body_entered():
	print_debug("Checkpoint 1 entered with code")
	Events.emit_signal("CheckPoint1")
	


func _on_checkpoint_1_body_entered(body):
	Events.emit_signal("CheckPoint1")


func _on_checkpoint_2_body_entered(body):
	Events.emit_signal("CheckPoint2")


func _on_checkpoint_3_body_entered(body):
	Events.emit_signal("CheckPoint3")
