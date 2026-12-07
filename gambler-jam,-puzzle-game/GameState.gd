extends Node

signal live_changed(new_lives: int)
signal anger_changed(new_anger: int)

var lives: int = 3
var anger_level: int = 1
var current_level: int = 1
var levels: Array[String] = [
	"res://level_01.tscn",
	"res://level_02.tscn",
	"res://level_03.tscn",
	"res://level_04.tscn",
	"res://level_05.tscn"
]
var is_reloading: bool = false


func _change_or_reload(path: String = "") -> void:
	if path != "" and ResourceLoader.exists(path):
		get_tree().change_scene_to_file(path)
	elif get_tree().current_scene != null:
		get_tree().reload_current_scene()
	await get_tree().process_frame
	is_reloading = false


func get_speed_multiplier() -> float:
	return 1.0 + (current_level - 1) * 0.35


func lose_life() -> void:
	if is_reloading:
		return
	is_reloading = true

	lives -= 1
	live_changed.emit(lives)
	anger_level = mini(anger_level + 2, 11)
	anger_changed.emit(anger_level)

	if lives <= 0 or anger_level >= 11:
		lives = 3
		live_changed.emit(lives)
		anger_level = 1
		anger_changed.emit(anger_level)
		current_level = 1
		call_deferred("_change_or_reload", levels[0])
	else:
		call_deferred("_change_or_reload")


func complete_level() -> void:
	if is_reloading:
		return
	is_reloading = true

	lives += 1
	live_changed.emit(lives)
	anger_level = maxi(anger_level - 1, 1)
	anger_changed.emit(anger_level)
	current_level += 1

	if current_level <= levels.size():
		call_deferred("_change_or_reload", levels[current_level - 1])
	else:
		current_level = 1
		lives = 3
		live_changed.emit(lives)
		anger_level = 1
		anger_changed.emit(anger_level)
		call_deferred("_change_or_reload", levels[0])
