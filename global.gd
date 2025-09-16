extends Node
var timeTaken=0.0
var levelFinished: bool=false
var confirmFinish: bool=false

var restartReminder: bool=false

var particles: bool=false

var playerX: int
var playerY: int
var groundslamming: bool=false
var playerMovement: bool=true
var broadcastDeath: bool=false

#stores level ranks as string and integer
var rankTutorial
var rankTutorialInt=0
var rank1
var rank1Int=0
var rank2
var rank2Int=0
var rank3
var rank3Int=0

var currentLevel=" "

func _physics_process(_delta: float) -> void:
	
	if currentLevel=="Tutorial":
		if levelFinished==true:
			if timeTaken>=26.0:
				rankTutorial="F"
				rankTutorialInt=1
			elif timeTaken<26.0 and timeTaken>=22.0:
				rankTutorial="E"
				rankTutorialInt=2
			elif timeTaken<22.0 and timeTaken>=18.0:
				rankTutorial="D"
				rankTutorialInt=3
			elif timeTaken<18.0 and timeTaken>=14.0:
				rankTutorial="C"
				rankTutorialInt=4
			elif timeTaken<14.0 and timeTaken>=10.0:
				rankTutorial="B"
				rankTutorialInt=5
			elif timeTaken<10.0 and timeTaken>5.0:
				rankTutorial="A"
				rankTutorialInt=6
			else:
				print(timeTaken)
				print("impossible")
			print(rankTutorial)
			print(timeTaken)
		if confirmFinish==true:
			levelFinished=false
			
	if currentLevel=="Level1":
		if levelFinished==true:
			if timeTaken>=27.0:
				rank1="F"
				rank1Int=1
			elif timeTaken<27.0 and timeTaken>=23.0:
				rank1="E"
				rank1Int=2
			elif timeTaken<23.0 and timeTaken>=19.0:
				rank1="D"
				rank1Int=3
			elif timeTaken<19.0 and timeTaken>=15.0:
				rank1="C"
				rank1Int=4
			elif timeTaken<15.0 and timeTaken>=11.0:
				rank1="B"
				rank1Int=5
			elif timeTaken<11.0 and timeTaken>5.0:
				rank1="A"
				rank1Int=6
			else:
				print(timeTaken)
				print("impossible")
			print(rank1)
			print(timeTaken)
		if confirmFinish==true:
			levelFinished=false
	else:
		pass
		
	if currentLevel=="Level2":
		if levelFinished==true:
			if timeTaken>=27.5:
				rank2="F"
				rank2Int=1
			elif timeTaken<27.5 and timeTaken>=23.5:
				rank2="E"
				rank2Int=2
			elif timeTaken<23.5 and timeTaken>=19.5:
				rank2="D"
				rank2Int=3
			elif timeTaken<19.5 and timeTaken>=15.5:
				rank2="C"
				rank2Int=4
			elif timeTaken<15.5 and timeTaken>=11.5:
				rank2="B"
				rank2Int=5
			elif timeTaken<11.5 and timeTaken>5.0:
				rank2="A"
				rank2Int=6
			else:
				print(timeTaken)
				print("impossible")
			print(rank2)
			print(timeTaken)
		if confirmFinish==true:
			levelFinished=false
	
	if currentLevel=="Level3":
		if levelFinished==true:
			if timeTaken>=19.5:
				rank3="F"
				rank3Int=1
			elif timeTaken<19.5 and timeTaken>=17.5:
				rank3="E"
				rank3Int=2
			elif timeTaken<17.5 and timeTaken>=15.5:
				rank3="D"
				rank3Int=3
			elif timeTaken<15.5 and timeTaken>=13.5:
				rank3="C"
				rank3Int=4
			elif timeTaken<13.5 and timeTaken>=11.5:
				rank3="B"
				rank3Int=5
			elif timeTaken<11.5 and timeTaken>5.0:
				rank3="A"
				rank3Int=6
			else:
				print(timeTaken)
				print("impossible")
			print(rank3)
			print(timeTaken)
		if confirmFinish==true:
			levelFinished=false
