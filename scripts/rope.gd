class_name Rope
extends Line2D

@export var tent_atttachment_point: Node2D
@export var audio: AudioStreamPlayer2D

@export_range(1, 20) var segments = 5
@export_range(0, 50) var min_sag = 0.0
@export_range(0, 200) var max_sag = 50.0
@export_range(0.1, 2.0, 0.1) var pull_ramp_duration = 1.0

var sag_amount = max_sag
var sag_tween: Tween

var rope_points = []

func _ready() -> void:
	for i in segments + 2:
		rope_points.append(Vector2.ZERO)
	update_rope()

func _process(_delta: float) -> void:
	update_rope()

func pull():
	if sag_tween:
		sag_tween.kill()
	sag_tween = get_tree().create_tween()
	sag_tween.tween_property(self, "sag_amount", min_sag, pull_ramp_duration).set_ease(Tween.EASE_OUT)
	
	if audio && !audio.playing:
		audio.play()

func let_go():
	if sag_tween:
		sag_tween.kill()
	sag_tween = get_tree().create_tween()
	sag_tween.tween_property(self, "sag_amount", max_sag, pull_ramp_duration).set_ease(Tween.EASE_OUT)

func update_rope():
	for i in segments + 2:
		var t = 1.0 - 1.0 / (segments + 1) * i
		rope_points[i] = lerp(Vector2.ZERO, tent_atttachment_point.global_position - global_position, t) + Vector2.DOWN * sin(t * PI) * sag_amount
	points = rope_points
