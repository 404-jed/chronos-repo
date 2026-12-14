extends Node2D



func _on_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/game_manager.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
