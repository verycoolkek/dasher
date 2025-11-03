extends Node2D
@onready var sound: AudioStreamPlayer2D = $sound

func _ready() -> void:
	sound.play()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levelSelect.tscn")
