extends Node
var character_move = true
var has_gasoline = false
var has_matches = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed('ui_p'):
		character_move = true
		has_gasoline = false
		has_matches = false
		get_tree().change_scene_to_file('res://empty.tscn')
