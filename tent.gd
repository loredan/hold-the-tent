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
	var leaned_transform = Transform2D(0.0, Vector2.ZERO, current_lean, Vector2(current_lean * $tent_sprite.texture.get_height() * (pivot_y/2)*0, 0))
	$tent_collider.transform.position
	$tent_sprite.transform = leaned_transform
