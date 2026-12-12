extends Node2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player") 
	GameState.anger_changed.connect(_on_anger_changed)
	_on_anger_changed(GameState.anger_level)
	GameState.meltdown_triggered.connect(_on_meltdown)

func _on_meltdown():
	GameState.play_gameover()
	GameState.music_player.stop()
	
	var pieces: Array[Node2D] = []
	var speeds: Array[float] = []
	var spins: Array[float] = []
	
	var cam := get_viewport().get_camera_2d()
	
	var elapsed := 0.0
	while elapsed < 1.5:
		var dt := get_process_delta_time()
		elapsed += dt
		if cam:
			cam.offset = Vector2(randf_range(-20, 20), randf_range(-20, 20))
		await get_tree().process_frame
	for node in get_tree().current_scene.get_children():
		if node is TileMapLayer:
			node.collision_enabled = false
		if node is Node2D and node != self and not node.is_in_group("player"):
			pieces.append(node)
			speeds.append(randf_range(400.0, 800.0))
			spins.append(randf_range(-4.0, 4.0))
	
	var fall_elapsed := 0.0
	while fall_elapsed <1.0:
		var dt := get_process_delta_time()
		fall_elapsed += dt
		for i in pieces.size():
			if is_instance_valid(pieces[i]):
				pieces[i].position.y += speeds[i] * dt
				pieces[i].rotation += spins[i] * dt
		await get_tree().process_frame

	if cam:
		cam.offset = Vector2.ZERO
	GameState.is_reloading = false
	get_tree().change_scene_to_file("res://gameover.tscn")
			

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
	
