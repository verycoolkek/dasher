extends Camera2D

func _physics_process(delta: float) -> void:
	self.position=get_global_mouse_position() * 0.1
