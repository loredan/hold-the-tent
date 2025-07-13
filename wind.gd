extends AudioStreamPlayer

@export_range(0.0, 1.0, 0.05) var min_volume = 0.1
@export_range(0.0, 1.0, 0.05) var max_volume = 1.0

var wind_force: float = 0.0

func _process(delta: float) -> void:
	volume_linear = min_volume + abs(wind_force) * (max_volume - min_volume)
