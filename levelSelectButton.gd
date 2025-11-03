extends Node2D
@onready var sound: AudioStreamPlayer2D = $sound

func _ready() -> void:
	sound.play()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://1-1.tscn")



func _on_level_1_button_pressed():
	if global.rankTutorialInt>3:
		get_tree().change_scene_to_file("res://level_1.tscn")
	else:
		pass


func _on_level_2_button_pressed() -> void:
	if global.rank1Int>3:
		get_tree().change_scene_to_file("res://level_2.tscn")
	else:
		pass


func _on_level_3_button_pressed() -> void:
	if global.rank2Int>3:
		get_tree().change_scene_to_file("res://level_3.tscn")
	else:
		pass
