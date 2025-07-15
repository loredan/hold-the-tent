class_name LimitedVolumeAudioPlayer
extends AudioStreamPlayer

@export_range(0.0, 1.0, 0.05) var min_volume: float = 0.1
@export_range(0.0, 1.0, 0.05) var max_volume: float = 1.0

func set_volume(ratio: float):
	volume_linear = min_volume + clampf(ratio, 0, 1) * (max_volume - min_volume)
