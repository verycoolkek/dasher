extends StaticBody2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("test")
	print(global.groundslamming)
	if global.groundslamming==true:
		print("test")
		$CollisionShape2D.set_deferred("disabled", true)
		$Layer0.modulate.a=0
	if body.name=="CharacterBody2D":
		pass
