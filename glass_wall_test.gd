extends StaticBody2D
@onready var sfx_glass_break: AudioStreamPlayer2D = $sfx_glassBreak


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("test")
	print(global.groundslamming)
	if global.groundslamming==true:
		print("test")
		$CollisionShape2D.set_deferred("disabled", true)
		$Layer0.modulate.a=0
		sfx_glass_break.play()
	if body.name=="CharacterBody2D":
		pass
