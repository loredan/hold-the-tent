class_name Game
extends Node2D

@export_group("Visual")
@export_range(-1, 1) var initial_wind = 0.0
@export_range(0, 90, 1.0, "radians_as_degrees", "degrees") var max_rain_angle = PI / 6

@onready var wind_sound: AudioStreamPlayer = owner.find_child("WindSound")

func apply_wind(wind: float):
	$rain.set_rain_angle(max_rain_angle * wind)
	$Tent.wind_force = wind
	wind_sound.wind_force = wind
