extends Label

func _physics_process(_delta):
	self.text="Rank: " + str(global.rank1)
	if global.rankTutorialInt<3:
		self.text="Locked"
	elif global.rank1Int<1 and global.rankTutorialInt>3:
		self.text="Unattempted"
	elif global.rank1Int>0:
		self.text="Rank: " + str(global.rank1)
