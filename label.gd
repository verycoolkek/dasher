extends Label

func _physics_process(delta: float) -> void:
	if global.levelFinished==true:
		if global.currentLevel=="Tutorial":
			self.position=Vector2(global.playerX, global.playerY-500)
			self.text="Rank: " + str(global.rankTutorial) + "\nTime: " + str(global.timeTaken) + " s"
			global.confirmFinish=true
			
		if global.currentLevel=="Level1":
			self.position=Vector2(global.playerX, global.playerY-500)
			self.text="Rank: " + str(global.rank1) + "\nTime: " + str(global.timeTaken) + " s"
			global.confirmFinish=true
		
		if global.currentLevel=="Level2":
			self.position=Vector2(global.playerX, global.playerY-500)
			self.text="Rank: "+str(global.rank2)+"\nTime: "+str(global.timeTaken)+" s"
			global.confirmFinish=true
		
		if global.currentLevel=="Level3":
			self.position=Vector2(global.playerX, global.playerY-500)
			self.text="Rank: "+str(global.rank3)+"\nTime: "+str(global.timeTaken) + " s"
			global.confirmFinish=true
