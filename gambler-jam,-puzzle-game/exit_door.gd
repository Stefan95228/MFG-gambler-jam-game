extends Area2D

var is_open: bool = false

func open_door()-> void:
	is_open = true
	

func close_door() -> void:
	is_open = false
	



func _on_body_entered(body: Node2D) -> void:
	if is_open and body.is_in_group("player"):
		GameState.complete_level()
