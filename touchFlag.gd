extends Area2D
@onready var sfx_win: AudioStreamPlayer2D = $sfx_win

func _on_body_entered(body: Node2D) -> void:
	if body.name=="CharacterBody2D":
		global.levelFinished=true
		global.confirmFinish=false
		global.playerMovement=false
		sfx_win.play()
