extends Node2D

@export_group("Visual")
@export_range(-1, 1) var initial_wind = 0.0
@export_range(0, 90, 1.0, "radians_as_degrees", "degrees") var max_rain_angle = PI / 6

func apply_wind(wind: float):
	$rain.process_material.direction = Vector3.UP.rotated(Vector3.FORWARD, max_rain_angle * wind)
	$Tent.wind_force = wind
