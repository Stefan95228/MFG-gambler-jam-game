extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_startbutton_pressed() -> void:
	GameState.play_click()
	await get_tree().create_timer(0.15).timeout
	if not GameState.music_player.playing:
		GameState.music_player.play()
	GameState.load_game()
	var target_level := GameState.levels[GameState.current_level - 1]
	if not ResourceLoader.exists(target_level):
		GameState.current_level = 1
		target_level = GameState.levels[0]
	get_tree().change_scene_to_file(GameState.levels[GameState.current_level - 1])
	print("Start clicked!")
	


func _on_savebutton_pressed() -> void:
	GameState.play_click()
	GameState.click_player.play()
	GameState.save_game()
	print("Save clikedlevel o")
