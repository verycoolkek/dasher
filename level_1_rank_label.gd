extends Label

func _physics_process(_delta):
	
	if global.rankTutorialInt<4:
		self.text="Locked"
	elif global.rank1Int==0 and global.rankTutorialInt>3:
		self.text="Unattempted"
	else:
		self.text="Rank: " + str(global.rank1)
