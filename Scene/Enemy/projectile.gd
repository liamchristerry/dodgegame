extends RigidBody2D

var ImpulseVectorX: int
var LinearSpeedVector: int
var AccelerateLoop: int
var AccelerateLoopRange: int
var ParentCannonPOS


func _ready():
	_get_cannon()
	_set_vectors()
	_fire_projectile()
	_damp_loop(10)
	
func _process(_delta):
	pass
	#print_debug(self.global_position)

func _get_cannon():
	var ParentCannon = get_parent()
	ParentCannonPOS = ParentCannon.global_position
	#print_debug(ParentCannonPOS)
	#print_debug(self.global_position)

func _set_vectors() -> void:
	#print_debug("Vectors are set")
# This function defines the direction the projectiles will move and how fast. 
	if ParentCannonPOS.x < 30:
		ImpulseVectorX = 100
		LinearSpeedVector = 30
		AccelerateLoop = 7
		AccelerateLoopRange = 51
	else: 
		ImpulseVectorX = -100
		LinearSpeedVector = -30
		AccelerateLoop = -7
		AccelerateLoopRange = -51
		
func _fire_projectile() -> void:
	#print_debug("Projectile is fired")
	self.apply_impulse(Vector2(ImpulseVectorX,0))
	
func _damp_loop(number: int) -> void:
# Adds damp (slows down object) to the rocket. Then after loop removes all damp to 0 (defuault) 
	for i in range(number):
		await $RocketTimer.timeout
		self.linear_damp += .25
	self.linear_damp = 0
	#print_debug(self.linear_velocity)
	_accelerate_loop(AccelerateLoop)
	
func _accelerate_loop(number: int) -> void:
	var UpdatedRocketVector = Vector2(LinearSpeedVector, 0)###
	#Picked 30 since its roughly what the volicity is and I need to set the variable to something
	#print_debug(self.linear_velocity)
	for i in range(0, AccelerateLoopRange, number):
		#print_debug(self.linear_velocity)
		await $RocketTimer.timeout
		var VectorToAdd = Vector2(i, 0)
		UpdatedRocketVector += VectorToAdd
		self.linear_velocity = UpdatedRocketVector

func _on_visible_on_screen_enabler_2d_screen_exited():
	#print_debug("No longer on screen. Removing Projectile")
	self.queue_free()

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		print_debug("hit player")
		Events.emit_signal("Damnage")
		self.queue_free()
