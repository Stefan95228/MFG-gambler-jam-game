extends Area2D

@export var base_speed: float = 150.0
@export var move_offset: Vector2 = Vector2(200, 0)
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray: RayCast2D = $RayCast2D

var start_pos: Vector2
var target_pos: Vector2

func _ready() -> void:
	start_pos = global_position
	target_pos = start_pos + move_offset
	anim.play("walk")

func _physics_process(delta: float) -> void:
	var dir_x := signf(target_pos.x - global_position.x)
	if dir_x != 0.0:
		anim.flip_h = dir_x < 0.0
		ray.target_position.x = dir_x * 24.0
		ray.force_raycast_update()
	for body in get_overlapping_bodies():
		if body.is_in_group("push_block"):
			queue_free()
			return


	if ray.is_colliding():
		var hit = ray.get_collider()
		if hit != null and not hit.is_in_group("player") and not hit.is_in_group("push_block"):
			global_position.x -= dir_x * 4.0
			if target_pos.is_equal_approx(start_pos):
				target_pos = start_pos + move_offset
			else:
				target_pos = start_pos
			return

	global_position = global_position.move_toward(target_pos, base_speed * GameState.get_speed_multiplier() * delta)

	if global_position.is_equal_approx(target_pos):
		if target_pos.is_equal_approx(start_pos):
			target_pos = start_pos + move_offset
		else:
			target_pos = start_pos

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameState.lose_life()
		
	if body.is_in_group("push_block"):
		if absf(body.linear_velocity.x) > 10.0 or body.linear_velocity.y > 50.0:
			queue_free()
	elif body.is_in_group("player"):
		GameState.lose_life()
