extends Node
signal live_changed(new_lives: int)
signal anger_changed(new_anger: int)
signal meltdown_triggered

var lives: int = 3
var anger_level: int = 1
var current_level: int = 1
var levels: Array[String] = [
	"res://level_1.tscn",
	"res://level_2.tscn",
	"res://level_3.tscn",
	"res://level_4.tscn",
	"res://level_5.tscn"
]
var is_reloading: bool = false

var music_player: AudioStreamPlayer
var click_player: AudioStreamPlayer
var gameover_player: AudioStreamPlayer

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.stream = preload("res://Assets/Sound/2026-12-10T11_15_58.224Z.wav")
	music_player.volume_db = -23.0
	add_child(music_player)
	music_player.finished.connect(music_player.play)
	

	click_player = AudioStreamPlayer.new()
	click_player.stream = preload("res://Assets/Sound/menu_click.mp3")
	click_player.volume_db = 18.0
	add_child(click_player)

	gameover_player = AudioStreamPlayer.new()
	gameover_player.stream = preload("res://Assets/Sound/2026-12-11T17_23_41.647Z.wav")
	add_child(gameover_player)

func play_click() -> void:
	click_player.play()

func play_gameover() -> void:
	music_player.stop()
	gameover_player.play()



func _change_or_reload(path: String = "") -> void:
	if path != "" and ResourceLoader.exists(path):
		get_tree().change_scene_to_file(path)
	elif get_tree().current_scene != null:
		get_tree().reload_current_scene()
	await get_tree().process_frame
	is_reloading = false


func get_speed_multiplier() -> float:
	return 1.0 + (current_level - 1) * 0.25


func lose_life() -> void:
	if is_reloading:
		return
	is_reloading = true

	lives -= 1
	live_changed.emit(lives)
	anger_level = mini(anger_level + 2, 11)
	anger_changed.emit(anger_level)

	if lives <= 0 or anger_level >= 11:
		meltdown_triggered.emit()
		
		
	else:
		call_deferred("_change_or_reload")


func complete_level() -> void:
	if is_reloading:
		return
	is_reloading = true

	var current_path := get_tree().current_scene.scene_file_path
	var idx := levels.find(current_path)
	if idx != -1:
		current_level = idx + 1

	lives += 1
	live_changed.emit(lives)
	anger_changed.emit(anger_level)
	current_level += 1
	save_game()

	if current_level <= levels.size():
		call_deferred("_change_or_reload", levels[current_level - 1])
	else:
		current_level = 1
		lives = 3
		live_changed.emit(lives)
		anger_level = 1
		anger_changed.emit(anger_level)
		save_game()
		call_deferred("_change_or_reload", "res://finish_game.tscn")

func save_game() -> void:
	var config := ConfigFile.new()
	config.set_value("progress", "level", current_level)
	config.set_value("progress", "lives", lives)
	config.set_value("progress", "anger", anger_level)
	config.save("user://save.cfg")

func load_game() -> bool:
	var config := ConfigFile.new()
	if config.load("user://save.cfg") != OK:
		return false
	current_level = config.get_value("progress", "level", 1)
	lives = config.get_value("progress", "lives", 3)
	anger_level = config.get_value("progress", "anger", 1)
	live_changed.emit(lives)
	anger_changed.emit(anger_level)
	return true
