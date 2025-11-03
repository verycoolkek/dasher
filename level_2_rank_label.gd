extends Label

func _physics_process(_delta):
	self.text="Rank: " + str(global.rank2)
	if global.rank1Int<4:
		self.text="Locked"
	elif global.rank2Int<1 and global.rank1Int>3:
		self.text="Unattempted"
	elif global.rank2Int>0:
		self.text="Rank: " + str(global.rank2)
