extends Label

func _physics_process(_delta):
	self.text="Rank: " + str(global.rankTutorial)
	if global.rankTutorialInt<1:
		self.text="Unattempted"
