extends Area2D

@export var ProjectileScene: PackedScene

func _ready():
	$FireTimer.wait_time = randf_range(2.0, 6.0)
	$FireTimer.start()

func _process(delta):
	pass

func _on_fire_timer_timeout():
	print_debug("Fire!!")
	_projectile_spawner(self.global_position)

func _projectile_spawner(Customposition):
	var Projectile = ProjectileScene.instantiate()
	Projectile.global_position == Customposition
	add_child(Projectile)
	
