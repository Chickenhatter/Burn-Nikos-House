extends Node2D
var leg1 = false
var leg2 = false
var leg3 = false
var leg4 = false
var leg5 = false
var leg6 = false
var leg7 = false
var leg8 = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.wd
func _process(delta: float) -> void:
	#look_at($"../main_protag".global_position)
	#$".".rotation_degrees -= 25
	
	
	
	
	if leg1 == true:
		$legs/Node2D.rotation_degrees += 3
		if $legs/Node2D.rotation_degrees > 30:
			leg1 = false
	else:
		$legs/Node2D.rotation_degrees -= 3
		if $legs/Node2D.rotation_degrees < 1:
			leg1 = true
	
	
	if leg2 == true:
		$legs/Node2D2.rotation_degrees -= 3
		if $legs/Node2D2.rotation_degrees < 330:
			leg2 = false
	else:
		$legs/Node2D2.rotation_degrees += 3
		if $legs/Node2D2.rotation_degrees > 355.9:
			leg2 = true
	
	
	
	if leg3 == true:
		$legs/Node2D3.rotation_degrees += 3
		if $legs/Node2D3.rotation_degrees > 30:
			leg3 = false
	else:
		$legs/Node2D3.rotation_degrees -= 3
		if $legs/Node2D3.rotation_degrees < 1:
			leg3 = true
	
	
	
	if leg4 == true:
		$legs/Node2D4.rotation_degrees -= 3
		if $legs/Node2D4.rotation_degrees < 330:
			leg4 = false
	else:
		$legs/Node2D4.rotation_degrees += 3
		if $legs/Node2D4.rotation_degrees > 355.9:
			leg4 = true
	
	if leg5 == true:
		$legs/Node2D5.rotation_degrees += 3
		if $legs/Node2D5.rotation_degrees > 30:
			leg5 = false
	else:
		$legs/Node2D5.rotation_degrees -= 3
		if $legs/Node2D5.rotation_degrees < 1:
			leg5 = true
	
	if leg6 == true:
		$legs/Node2D6.rotation_degrees -= 3
		if $legs/Node2D6.rotation_degrees < 330:
			leg6 = false
	else:
		$legs/Node2D6.rotation_degrees += 3
		if $legs/Node2D6.rotation_degrees > 355.9:
			leg6 = true
	if leg7 == true:
		$legs/Node2D7.rotation_degrees += 3
		if $legs/Node2D7.rotation_degrees > 30:
			leg7 = false
	else:
		$legs/Node2D7.rotation_degrees -= 3
		if $legs/Node2D7.rotation_degrees < 1:
			leg7 = true
	if leg8 == true:
		$legs/Node2D8.rotation_degrees -= 3
		if $legs/Node2D8.rotation_degrees < 330:
			leg8 = false
	else:
		$legs/Node2D8.rotation_degrees += 3
		if $legs/Node2D8.rotation_degrees > 355.9:
			leg8 = true
