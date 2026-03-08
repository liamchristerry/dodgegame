extends Camera2D

var Camera1 := Vector2(352, 480)
var Camera2 := Vector2(352, -416)
var Camera3 := Vector2(352, -1312)


func _ready():
	self.global_position = Camera1 #Set camera to anchor 1 by default
	Events.CheckPoint1.connect(_on_checkpoint_1)
	Events.CheckPoint2.connect(_on_checkpoint_2)
	Events.CheckPoint3.connect(_on_checkpoint_3)

func _on_checkpoint_1():
	print_debug("Checkpoint 1 Reached")
	var tween = create_tween()
	tween.tween_property(self, "global_position", Camera2, 0.5)

func _on_checkpoint_2():
	print_debug("Checkpoint 2 Reached")
	var tween = create_tween()
	tween.tween_property(self, "global_position", Camera3, 0.5)
	
func _on_checkpoint_3():
	print_debug("Checkpoint 3 Reached")



