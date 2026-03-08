extends Area2D

var TileSize = 64

func _on_body_entered(body):
	Events.emit_signal("UpdateGameDictionary", "GateKey", 1) #to update dictionary
	Events.emit_signal("CollectGateKey") # to update the HUD
	self.queue_free()
