extends Node2D
var thinbg = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if thinbg == true:
		$"../Character/main_protag/black".self_modulate.a += 0.01


func _on_change_to_house_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		thinbg = true
		await get_tree().create_timer(3.0).timeout
		get_tree().change_scene_to_file('res://hui8wad.tscn')
