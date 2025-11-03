extends Area2D
@onready var sfx_death: AudioStreamPlayer2D = $sfx_death


func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print("touched spike")
	print(body.name)
	
	if body.name=="CharacterBody2D":
		global.particles=true
		global.playerMovement=false
		global.broadcastDeath=true
		sfx_death.play()
