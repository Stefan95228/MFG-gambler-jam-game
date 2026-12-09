extends Node2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player") 
	GameState.anger_changed.connect(_on_anger_changed)
	_on_anger_changed(GameState.anger_level)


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
	
