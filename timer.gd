extends Label
var timeTaken=0.0

func _start(_delta):
	$Timer.connect("timeout", Callable(self, "updateTime"))

func _physics_process(_delta):
	$Timer.start()

func _updateTime():
	timeTaken+=0.1
	self.text=timeTaken
	print(timeTaken)
