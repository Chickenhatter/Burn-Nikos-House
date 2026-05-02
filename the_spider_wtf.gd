extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	var movement = Vector2.ZERO
	movement.y -= 1
	var target_pos = $"../main_protag".position
	var target_angle = (target_pos - global_position).angle()
	rotation = lerp_angle(rotation, target_angle, 3 * delta)
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * 300 * delta
	move_and_slide()
