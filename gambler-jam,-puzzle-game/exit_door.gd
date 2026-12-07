extends Area2D

var is_open: bool = false

func open_door()-> void:
	is_open = true
	$ColorRect.color = Color.GOLD

func close_door() -> void:
	is_open = false
	$ColorRect.color = Color.DARK_RED



func _on_body_entered(body: Node2D) -> void:
	if is_open and body.is_in_group("player"):
		GameState.complete_level()
