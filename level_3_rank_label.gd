extends Label

func _physics_process(_delta):
	self.text="Rank: " + str(global.rank3)
	if global.rank2Int<3:
		self.text="Locked"
	elif global.rank3Int<1 and global.rank2Int>3:
		self.text="Unattempted"
	elif global.rank3Int>0:
		self.text="Rank: " + str(global.rank3)
