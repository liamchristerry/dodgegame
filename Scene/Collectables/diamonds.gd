extends Area2D


func _on_body_entered(body):
	Events.emit_signal("CollectDiamond", 1) # should be updated to use the UpdateGameDict function
	self.queue_free()
