extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_gasoline_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		if transfer.has_gasoline == false:
			transfer.has_gasoline = true
			transfer.character_move = false
			$gasoline/gasoline/gasoline.play('animate')
			$gasoline.global_position = $"../Character/main_protag".global_position
			await get_tree().create_timer(2.0).timeout
			$gasoline/gasoline/gasoline.play('picked_up')
			transfer.character_move = true


func _on_matches_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		if transfer.has_matches == false:
			transfer.has_matches = true
			transfer.character_move = false
			$matches/matches/matches.play('animate')
			$matches.global_position = $"../Character/main_protag".global_position
			await get_tree().create_timer(2.0).timeout
			$matches/matches/matches.play('picked_up')
			transfer.character_move = true
