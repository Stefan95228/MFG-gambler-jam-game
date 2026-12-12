extends CharacterBody2D
@export var push_force: float = 200.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


const Speed = 300.0
const JUMP_VELOCITY = -450.0

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction < 0: anim.flip_h = false
	if direction > 0: anim.flip_h = true
	
	if not is_on_floor(): anim.play("jump")
	elif direction != 0: anim.play("walk")
	else: anim.stop()
	
	velocity.x = direction * Speed
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
		
	var cam := get_viewport().get_camera_2d()
	if cam:
		global_position.x = clampf(global_position.x, cam.limit_left + 24.0, cam.limit_right - 24.0)

	
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is RigidBody2D:
			collider.apply_central_impulse(-collision.get_normal() * push_force)
