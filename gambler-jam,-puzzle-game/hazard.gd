extends Area2D

@export var base_speed: float = 150.0
@export var move_offset: Vector2 = Vector2(200, 0)
var start_pos: Vector2
var target_pos: Vector2



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pos = global_position
	target_pos = start_pos + move_offset
	


func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target_pos, base_speed * GameState.get_speed_multiplier() * delta)
	
	if global_position.is_equal_approx(target_pos):
		if target_pos.is_equal_approx(start_pos):
			target_pos = start_pos + move_offset
		else:
			target_pos = start_pos
	


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameState.lose_life()
