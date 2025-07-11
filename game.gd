extends Node2D

@export_range(-1, 1) var wind = 1.0
@export_range(-90, 90) var max_rain_angle = 30

func _process(delta: float) -> void:
	$rain.process_material.direction = Vector3.UP.rotated(Vector3.FORWARD, max_rain_angle * PI / 180 * wind)
	$tent.wind_force = wind
