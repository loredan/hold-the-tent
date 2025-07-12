class_name Rain
extends GPUParticles2D

var rain_angle = 0

func start():
	set_rain_angle(0)
	var amount_tween = get_tree().create_tween()
	amount_tween.tween_property(self, "amount_ratio", 1, 3).set_ease(Tween.EASE_IN_OUT)

func stop():
	var amount_tween = get_tree().create_tween()
	amount_tween.tween_property(self, "amount_ratio", 0, 3).set_ease(Tween.EASE_IN_OUT)
	amount_tween.parallel().tween_method(set_rain_angle, rain_angle, 0, 3).set_ease(Tween.EASE_IN_OUT)

func set_rain_angle(angle: float):
	rain_angle = angle
	process_material.direction = Vector3.UP.rotated(Vector3.FORWARD, angle)
