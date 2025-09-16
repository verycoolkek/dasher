extends CPUParticles2D

var active: bool=false

func _ready() -> void:
	self.emitting=global.particles
	print(self.emitting)
func _physics_process(delta: float) -> void:
	global_position=Vector2(global.playerX, global.playerY)
	if global.particles==true:
		self.emitting=true
		global.particles=false
	else:
		self.emitting=false
