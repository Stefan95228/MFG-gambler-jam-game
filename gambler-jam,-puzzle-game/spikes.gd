extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():
		if body.is_in_group("push_block"):
			queue_free()
			return



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameState.lose_life()
		
	if body.is_in_group("push_block"):
		if absf(body.linear_velocity.x) > 10.0 or body.linear_velocity.y > 50.0:
			queue_free()
	elif body.is_in_group("player"):
		GameState.lose_life()
