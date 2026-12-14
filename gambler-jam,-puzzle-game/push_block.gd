extends RigidBody2D

@onready var ray: RayCast2D = $RayCast2D
var bounce_cooldown: float = 0.0

func _physics_process(delta: float) -> void:
	if bounce_cooldown > 0.0:
		bounce_cooldown -= delta
		return

	
	for side in [-1.0, 1.0]:
		ray.target_position = Vector2(side * 34.0, 0.0)
		ray.force_raycast_update()
		if ray.is_colliding():
			var hit = ray.get_collider()
			if hit != null and not hit.is_in_group("player"):
				
				linear_velocity = Vector2(-side * 260.0, -90.0)
				bounce_cooldown = 0.35
				return
