extends Area2D
signal switch_activated
signal switch_deactivated



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("push_block") or not body.is_in_group("player"):
		switch_activated.emit()
		$ColorRect.color = Color.GREEN


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("push_block") or not body.is_in_group("player"):
		switch_deactivated.emit()
		$ColorRect.color = Color.GRAY
