extends Node2D

@onready var label=$Camera2D/TimeLabel
var timeTaken=0.0
var timeChange: bool=true
var setup: bool=false
var rounded
@onready var sound: AudioStreamPlayer2D = $sound

func _ready():
	sound.play()

func _start(_delta):
	pass

func _physics_process(_delta):
	global.currentLevel=get_tree().current_scene.name
	if setup==false:
		$TimerForLabel.connect("timeout", Callable(self, "updateTime"))
		setup=true
	
	label.text=str(rounded)
	if timeChange==true:
		
		$TimerForLabel.start()
		timeChange=false
	if global.levelFinished==true:
		global.timeTaken=rounded

func updateTime():
	global.timeTaken=rounded
	timeTaken+=0.1
	rounded=snapped(timeTaken, 0.1)
	label.text=str(rounded)
	timeChange=true
