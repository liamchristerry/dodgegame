extends AudioStreamPlayer

func play_music(stream):
	self.stream = stream
	play()
