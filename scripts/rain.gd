class_name Rain
extends GPUParticles2D

@export var rain_sound: LimitedVolumeAudioPlayer
@export_range(0, 90, 1.0, "radians_as_degrees", "degrees") var max_rain_angle = PI / 6

var max_rain: float = 1
var rain_angle: float = 0

func start():
	set_rain_angle(0)
	var amount_tween: Tween = get_tree().create_tween()
	amount_tween.tween_method(_set_rain_amount, amount_ratio, max_rain, 3).set_ease(Tween.EASE_IN_OUT)

func stop():
	var amount_tween: Tween = get_tree().create_tween()
	amount_tween.tween_method(_set_rain_amount, amount_ratio, 0, 3).set_ease(Tween.EASE_IN_OUT)
	
func _set_rain_amount(ratio: float):
	amount_ratio = ratio
	rain_sound.set_volume(ratio)

func set_rain_angle(angle: float):
	rain_angle = clampf(angle, -max_rain_angle, max_rain_angle)
	(process_material as ParticleProcessMaterial).direction = Vector3.UP.rotated(Vector3.FORWARD, angle)
