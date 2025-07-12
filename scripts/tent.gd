extends Node2D

@export_range(-1, 1) var pivot_y = 0.0
@export_range(0, 1) var max_lean = 0.2
@export var resistance = 50.0
@export var wind_force = 0.1

var current_lean = 0.0

func _process(delta: float):
	lean(wind_force / resistance * delta);

func lean(amount: float):
	current_lean = clampf(current_lean + amount, -max_lean, max_lean)
	#var new_collider_transform = Transform2D(
		#$tent_collider.rotation, 
		#$tent_collider.scale, 
		#current_lean, 
		#Vector2(current_lean * $tent_sprite.texture.get_height() * (pivot_y/2)*0, 0)
	#)
	var new_sprite_transform = Transform2D(
		$tent_sprite.rotation, 
		$tent_sprite.scale, 
		current_lean, 
		Vector2(current_lean * $tent_sprite.texture.get_height() * $tent_sprite.scale.y * (-pivot_y/2), 0)
	)
	print()
	#$tent_collider.transform = new_collider_transform
	$tent_sprite.transform = new_sprite_transform
