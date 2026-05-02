extends Node2D
var change = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Path2D/PathFollow2D.progress += 2
	if change == true:
		$"../main_protag/black".self_modulate.a += 0.01


func _on_escape_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		if transfer.has_matches == true:
			change = true
			transfer.character_move = false
			await get_tree().create_timer(2.0).timeout
			transfer.character_move = true
			get_tree().change_scene_to_file('res://fire.tscn')


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		change = true
		get_tree().change_scene_to_file('res://character.tscn')
