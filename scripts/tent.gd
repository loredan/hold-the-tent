class_name Tent
extends Node2D

@export_range(-1, 1) var pivot_y = 0.0
@export_range(0, 90, 1.0, "radians_as_degrees", "degrees") var max_lean = PI / 8
@export var wind_effect = 1.0
@export var rope_effect = 1.1

@export var wind_force = 0.1

var current_lean = 0.0
var left_pulling = false
var right_pulling = false

func _process(delta: float):
	lean((wind_force * wind_effect + (rope_effect if right_pulling else 0) - (rope_effect if left_pulling else 0)) * delta);

func lean(amount: float):
	current_lean = clampf(current_lean + amount, -max_lean, max_lean)
	var new_sprite_transform = Transform2D(
		$tent_sprite.rotation, 
		$tent_sprite.scale, 
		current_lean, 
		Vector2(
			sin(current_lean) * $tent_sprite.texture.get_height() * $tent_sprite.scale.y * (-pivot_y/2),
			(1 - cos(current_lean)) * $tent_sprite.texture.get_height() * $tent_sprite.scale.y * (-pivot_y/2)
		)
	)
	$tent_sprite.transform = new_sprite_transform
