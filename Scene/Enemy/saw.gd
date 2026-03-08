extends Node2D

@onready var PathFollow : PathFollow2D = $Path2D/PathFollow2D
#pixels per sec
var Speed = 100

func _process(delta):
	PathFollow.progress += Speed * delta


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		Events.emit_signal("Damnage")
		Speed *= -1
	#print_debug(Speed)
