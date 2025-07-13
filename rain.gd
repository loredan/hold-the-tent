extends AudioStreamPlayer

@export_range(0.0, 1.0, 0.05) var min_volume = 0
@export_range(0.0, 1.0, 0.05) var max_volume = 1.0

@onready var rain: Rain = owner.find_child("rain")

func _process(delta: float) -> void:
	volume_linear = min_volume + rain.amount_ratio * (max_volume - min_volume)
