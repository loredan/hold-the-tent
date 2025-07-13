class_name Tent
extends Node2D

@export_range(-1, 1) var pivot_y = 0.0
@export_range(0, 90, 1.0, "radians_as_degrees", "degrees") var max_lean = PI / 8
@export var wind_effect = 1.0
@export var rope_effect = 1.1

@export var collapse_duration = 0.2
@export var collapsed_scale_y = 0.1

var is_playing = false

var wind_force = 0.1

var current_lean = 0.0
var left_pulling = false
var right_pulling = false

@onready var initial_scale = $tent_sprite.scale
@onready var initial_position = $tent_sprite.position

func _process(delta: float):
	if (is_playing):
		var amount = (wind_force * wind_effect + (rope_effect if right_pulling else 0.0) - (rope_effect if left_pulling else 0.0)) * delta
		current_lean = clampf(current_lean + amount, -max_lean, max_lean)
		update_lean()

func update_lean():
	$tent_sprite.skew = current_lean
	$tent_sprite.position = Vector2(
		sin(current_lean) * $tent_sprite.texture.get_height() * $tent_sprite.scale.y * (-pivot_y/2),
		(1 - cos(current_lean)) * $tent_sprite.texture.get_height() * $tent_sprite.scale.y * (-pivot_y/2)
	)

func collapse():
	var collapse_tween = get_tree().create_tween()
	collapse_tween.tween_property(
		$tent_sprite,
		"scale",
		Vector2($tent_sprite.scale.x, collapsed_scale_y),
		collapse_duration
	).set_ease(Tween.EASE_IN)
	collapse_tween.parallel().tween_property(
		$tent_sprite,
		"position",
		Vector2($tent_sprite.position.x, -pivot_y * $tent_sprite.texture.get_height() / 2 * (1 - collapsed_scale_y)),
		collapse_duration
	).set_ease(Tween.EASE_IN)

func restore():
	var restore_tween = get_tree().create_tween()
	restore_tween.tween_method(_update_restore, current_lean, 0, 3).set_ease(Tween.EASE_IN_OUT)

func _update_restore(angle: float):
	current_lean = angle
	update_lean()

func reset():
	current_lean = 0
	update_lean()
	$tent_sprite.scale = initial_scale
