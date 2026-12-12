extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


	


func _on_button_pressed() -> void:
	GameState.play_click()
	await get_tree().create_timer(0.15).timeout
	if not GameState.music_player.playing:
		GameState.music_player.play()
	GameState.lives = 3
	GameState.anger_level = 1
	GameState.current_level = 1
	GameState.is_reloading = false
	GameState.live_changed.emit(3)
	GameState.anger_changed.emit(1)
	get_tree().change_scene_to_file("res://level_1.tscn")
