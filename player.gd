extends CharacterBody2D
var speed=700
var jumpVelocity=-600
var gravity=1500
var isReady: bool=true
var dashing: bool=false
var doubleJump: bool=true
var wallJumpVelocity=-1200
var wallJump: bool=true
var playerDisabledRecieved: bool=false
var facingLeft: bool = true
var facingRight: bool = false
var jumping: bool = false
@onready var animatedSprite2D=$AnimatedSprite2D
@onready var sfx_dash: AudioStreamPlayer2D = $sfx_dash
@onready var sfx_jump: AudioStreamPlayer2D = $sfx_jump
@onready var sound: AudioStreamPlayer2D = $sound

func _ready():
	sound.play()

func _physics_process(_delta):
	if Input.is_action_just_pressed("exit"):
		get_tree().change_scene_to_file("res://levelSelect.tscn")
	
	if not Input.is_anything_pressed():
		animatedSprite2D.play("idle")
	
	if Input.is_action_just_pressed("moveLeft"):
		animatedSprite2D.play("left")
	
	if Input.is_action_pressed("moveLeft") and Input.is_action_pressed("dash") and dashing==true:
		animatedSprite2D.play("dashLeft")
	
	if Input.is_action_pressed("moveRight") and Input.is_action_pressed("dash") and dashing==true:
		animatedSprite2D.play("dashRight")
	
	if Input.is_action_just_pressed("moveRight"):
		animatedSprite2D.play("right")
	
	global.playerX=self.position.x
	global.playerY=self.position.y
	
	if facingRight==true and Input.is_action_just_pressed("jump") and jumping==true:
		$AnimatedSprite2D.play("jumpRight")
	if jumping==false and facingRight==true and Input.is_action_pressed("moveRight"):
		$AnimatedSprite2D.play("right")
	
	if facingLeft==true and Input.is_action_just_pressed("jump") and jumping==true:
		$AnimatedSprite2D.play("jumpLeft")
	if jumping==false and facingLeft==true and Input.is_action_pressed("moveLeft"):
		$AnimatedSprite2D.play("left")
	
	if global.broadcastDeath==true:
		$AnimatedSprite2D.modulate.a-=0.009
		if $AnimatedSprite2D.modulate.a<0:
			get_tree().reload_current_scene()
			global.broadcastDeath=false
			global.playerMovement=true
	
	if Input.is_action_just_pressed("moveLeft"):
		facingLeft=true
		facingRight=false
	if Input.is_action_just_pressed("moveRight"):
		facingLeft=false
		facingRight=true
	
	if global.playerMovement==true:
		if Input.is_action_just_pressed("jump") and doubleJump==true and not is_on_floor():
			sfx_jump.play()
		
		playerDisabledRecieved=false
		if not is_on_floor():
			velocity.y+=gravity*_delta
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y=jumpVelocity
			jumping=true
		if Input.is_action_just_pressed("jump") and not is_on_floor() and doubleJump==true:
			velocity.y=jumpVelocity
			doubleJump=false
		
		var direction=Input.get_axis("moveLeft", "moveRight")
		velocity.x=speed*direction
		move_and_slide()
		
		if Input.is_action_just_pressed("groundSlam") and not is_on_floor():
			$groundslamcancelperiod.connect("timeout", Callable(self, "stopSlamming"))
			$groundslamcancelperiod.start()
			gravity=100000
			global.groundslamming=true
		if Input.is_action_just_pressed("resetLevel") and global.groundslamming==true:
			global.groundslamming=false
		if is_on_floor():
			jumping=false
			if global.groundslamming==true:
				pass
			gravity=1500
			isReady=true
			doubleJump=true
			wallJump=true
		if Input.is_action_just_pressed("dash") and isReady==true:
			dashing=true
			sfx_dash.play()
			$Timer2.connect("timeout", Callable(self, "dashDuration"))
			$Timer2.start()
			speed=2000
			isReady=false
		if Input.is_action_just_pressed("jump") and is_on_wall() and wallJump==true:
			velocity.y=wallJumpVelocity
			wallJump=false
		if Input.is_action_just_pressed("resetLevel"):
			get_tree().reload_current_scene()
	else:
		if playerDisabledRecieved==false:
			playerDisabledRecieved==true
			print("player movement disabled")

func dashDuration():
	dashing=false
	speed=700

func stopSlamming():
	global.groundslamming=false
