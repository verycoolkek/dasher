extends Button

func _physics_process(_delta):
	if global.levelFinished==true:
		self.position=Vector2(global.playerX-200, global.playerY+300)
		self.disabled=false


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://levelSelect.tscn")
	global.playerMovement=true
	global.levelFinished=false
	global.confirmFinish=false
