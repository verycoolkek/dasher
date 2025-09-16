extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name=="CharacterBody2D":
		global.levelFinished=true
		global.confirmFinish=false
		global.playerMovement=false
		
