extends Line2D

@export var tent_atttachment_point: Node2D
@export_range(1, 20) var segments = 5
@export_range(0, 50) var min_sag = 0.0
@export_range(0, 200) var max_sag = 50.0

@export_range(0, 50) var sag_amount = 50.0

var rope_points = []

func _ready() -> void:
	for i in segments + 2:
		rope_points.append(Vector2.ZERO)
	update_rope()

func _process(delta: float) -> void:
	update_rope()

func update_rope():
	for i in segments + 2:
		var t = 1.0 / (segments + 1) * i
		rope_points[i] = lerp(Vector2.ZERO, tent_atttachment_point.global_position - global_position, t) + Vector2.DOWN * sin(t * PI) * sag_amount
	points = rope_points
	print(rope_points)
