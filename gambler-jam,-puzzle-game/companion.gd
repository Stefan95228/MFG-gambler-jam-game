extends Node2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var player: Node2D
var is_melting_down: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player") 
	GameState.anger_changed.connect(_on_anger_changed)
	_on_anger_changed(GameState.anger_level)
	GameState.meltdown_triggered.connect(_on_meltdown)

func _on_meltdown() -> void:
	if is_melting_down:
		return
	is_melting_down = true
	GameState.play_gameover()
	GameState.music_player.stop()
	
	var cam:= get_viewport().get_camera_2d()
	await _shake_camera(cam, 1.5, 20.0)
	var pieces:= _prepare_falling_pieces()
	await _drop_pieces(pieces, 1.0)
	
	if cam and is_instance_valid(cam):
		cam.offset = Vector2.ZERO
	GameState.is_reloading = false
	get_tree().change_scene_to_file("res://gameover.tscn")
	
func _shake_camera(cam: Camera2D, duration: float, strength: float) -> void:
		var elapsed := 0.0
		while elapsed < duration:
			var dt := get_process_delta_time()
			elapsed += dt
			if cam and is_instance_valid(cam):
				cam.offset = Vector2(randf_range(-strength, strength), randf_range(-strength, strength))
			await get_tree().process_frame
			
func _drop_pieces(pieces: Array[Dictionary], duration: float) -> void:
		var elapsed:= 0.0
		while elapsed < duration:
			var dt := get_process_delta_time()
			elapsed += dt
			for item in pieces:
				var node: Node2D = item["node"]
				if is_instance_valid(node):
					node.position.y += item["speed"] * dt
					node.rotation += item["spin"] * dt
			await get_tree().process_frame
			
func _prepare_falling_pieces() -> Array[Dictionary]:
		var pieces : Array[Dictionary] = []
		var scene := get_tree().current_scene
		if scene == null:
			return pieces
		for node in scene.get_children():
			if node is TileMapLayer:
				node.collision_enabled = false
			if node is Node2D and node != self and not node.is_in_group("player"):
				pieces.append({"node": node, "speed": randf_range(400.0, 800.0), "spin": randf_range(-4.0, 4.0)})
		return pieces
	
	
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var hover_offset := Vector2(-45, -55 + sin(Time.get_ticks_msec() * 0.006) * 6.0)
	global_position = global_position.lerp(player.global_position + hover_offset, 5.0 * delta)
	
	if GameState.anger_level >= 4:
		var shake := (GameState.anger_level -3) * 0.6
		anim.position = Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	else:
		anim.position = Vector2.ZERO
		
func _on_anger_changed(new_anger: int) -> void:
	if new_anger <= 3:
			anim.modulate = Color(0.3, 0.9, 1.0) 
	elif new_anger <= 7:
		anim.modulate = Color(1.0, 0.9, 0.2) 
	elif new_anger <= 10:
		anim.modulate = Color(1.0, 0.3, 0.1) 
	else:
		anim.modulate = Color(1.0, 0.05, 0.05) 
	
