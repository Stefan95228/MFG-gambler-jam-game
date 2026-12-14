extends RigidBody2D
@onready var ray: RayCast2D = $RayCast2D





# Called every frame. 'delta' is the elapsed time since the previous frame.

func _physics_process(_delta: float) -> void:
	if not Input.is_key_pressed(KEY_E):
		return

	# Check both sides of the rock for the player
	for side in [-1.0, 1.0]:
		ray.target_position = Vector2(side * 42.0, 0.0)
		ray.force_raycast_update()
		if ray.is_colliding():
			var hit = ray.get_collider()
			if hit != null and hit.is_in_group("player"):
				linear_velocity.x = hit.velocity.x
				return
