extends Node2D
var lerpthere = false
var lerphere = false
var call = false
var open = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if lerpthere == true:
		$"../Character/main_protag".global_position = $"../Character/main_protag".global_position.lerp($Node2D.global_position, 0.01)
	if lerphere == true:
		$"../Character/main_protag".global_position = $"../Character/main_protag".global_position.lerp($Node2D2.global_position, 0.01)
	if call == true:
		if transfer.has_gasoline == true:
			$"../Character/main_protag/text".play('open it')
			open = true
		else:
			$"../Character/main_protag/text".play('gasoline')
		call = false



func _on_girl_body_entered(body: Node2D) -> void:
	if body.name == 'main_protag':
		if open == false:
			transfer.character_move = false
			lerpthere = true
			$"../Character/main_protag/Node2D/main_protag".play('up')
			await get_tree().create_timer(2.0).timeout
			lerpthere = false
			call = true
			if transfer.has_gasoline == true:
				await get_tree().create_timer(8.0).timeout
			else:
				await get_tree().create_timer(4.0).timeout
			lerphere = true
			$"../Character/main_protag/Node2D/main_protag".play('down')
			await get_tree().create_timer(2.0).timeout
			lerphere = false
			transfer.character_move = true
