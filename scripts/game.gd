extends Node2D

@export_group("Visual")
@export_range(-1, 1) var initial_wind = 0.0
@export_range(-90, 90, 1.0, "radians_as_degrees", "degrees") var max_rain_angle = PI / 6

@export_group("Gameplay")
@export_range(1, 20, 0.5, "suffix:с") var min_wind_change_time = 2.0
@export_range(1, 20, 0.5, "suffix:с") var max_wind_change_time = 10.0
@export_range(1, 20, 0.5, "suffix:c") var min_wind_ramp_time = 1.0
@export_range(1, 20, 0.5, "suffix:c") var max_wind_ramp_time = 5.0

var target_wind = initial_wind

var current_wind = target_wind
var wind_tween: Tween

var game_started = false

func apply_wind(wind: float):
	$rain.process_material.direction = Vector3.UP.rotated(Vector3.FORWARD, max_rain_angle * wind)
	$tent.wind_force = wind
