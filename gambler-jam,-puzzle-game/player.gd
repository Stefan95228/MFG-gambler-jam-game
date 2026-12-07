extends CharacterBody2D
@export var push_force: float = 150.0


const Speed = 300.0

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right","ui_up", "ui_down" )
	if direction:
		velocity = direction * Speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is RigidBody2D:
			collider.apply_central_impulse(-collision.get_normal() * push_force)
