extends CharacterBody2D
#https://kidscancode.org/godot_recipes/4.x/2d/grid_movement/index.html

@onready var ray = $RayCast2D
var AnimationSpeed = 3
var Moving = false
var TileSize = 64
var inputs = {"ui_right": Vector2.RIGHT,
			"ui_left": Vector2.LEFT,
			"ui_up": Vector2.UP,
			"ui_down": Vector2.DOWN}

func _ready():
	Events.Damnage.connect(_on_damnage)

func _unhandled_input(event):
	if Moving:
		return
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)

func move(dir):
	ray.target_position = inputs[dir] * TileSize
	ray.force_raycast_update()
	if !ray.is_colliding():
		var tween = create_tween()
		tween.tween_property(self, "position",
			position + inputs[dir] *    TileSize, 1.0/AnimationSpeed).set_trans(Tween.TRANS_SINE)
		Moving = true
		await tween.finished
		Moving = false

func _on_damnage():
	Utility.GameDict.PlayerHealth -= 1
	if Utility.GameDict.PlayerHealth == 0:
		get_tree().change_scene_to_file("res://Scene/UI/diedui.tscn")
