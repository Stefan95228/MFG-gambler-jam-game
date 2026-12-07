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

func get_speed_multiplier() -> float:
	return 1.0 + (current_level -1) * 0.35

func lose_life():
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
		if ResourceLoader.exists(levels[0]):
			get_tree().change_scene_to_file(levels[0])
		else:
			get_tree().reload_current_scene()
	else:
		get_tree().reload_current_scene()
		
	

func complete_level():
	
	lives += 1
	live_changed.emit(lives)
	anger_level = maxi(anger_level - 1, 1)
	anger_changed.emit(anger_level)	
	current_level += 1
	
	
	if current_level <= levels.size():
		var next_path := levels[current_level - 1]
		if ResourceLoader.exists(next_path):
			get_tree().change_scene_to_file(next_path)
		else:
			get_tree().reload_current_scene()
	
	
