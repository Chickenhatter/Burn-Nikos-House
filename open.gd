extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file('res://character.tscn')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$"../Images".self_modulate.a -= 0.01
	await get_tree().create_timer(4.0).timeout
