extends CharacterBody2D
var v = true
var silf = false
const SPEED = 300.0
const JUMP_VELOCITY = -400.0



func _ready() -> void:
	await get_tree().create_timer(30.0).timeout
	get_tree().change_scene_to_file('res://sdvf.tscn')

func _physics_process(_delta: float) -> void:
	v = true
	var movement = Vector2.ZERO
	if transfer.character_move == true:
		if Input.is_action_pressed('ui_w'):
			movement.y -= 1
			$Node2D/main_protag.play('up')
			$Node2D/AnimatedSprite2D.play('up')
			v = false
		if Input.is_action_pressed('ui_s'):
			movement.y += 1
			$Node2D/main_protag.play('down')
			$Node2D/AnimatedSprite2D.play('down')
			v = false
		if Input.is_action_pressed('ui_a'):
			movement.x -= 1
			$Node2D/main_protag.play('left')
			$Node2D/AnimatedSprite2D.play('left')
			v = false
		if Input.is_action_pressed('ui_d'):
			movement.x += 1
			$Node2D/main_protag.play('right')
			$Node2D/AnimatedSprite2D.play('right')
			v = false
		if v == true:
			$Node2D/main_protag.play('idle')
			$Node2D/AnimatedSprite2D.play('idle')
	velocity = movement * 300
	move_and_slide()
	if silf == true:
		$black.self_modulate.a += 0.1


func _on_baldiko_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		silf = true
		await get_tree().create_timer(3.0).timeout
		get_tree().change_scene_to_file('res://end.tscn')
