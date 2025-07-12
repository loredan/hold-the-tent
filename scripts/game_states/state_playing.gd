extends State

@export_range(1, 20, 0.5, "suffix:с") var min_wind_change_time = 2.0
@export_range(1, 20, 0.5, "suffix:с") var max_wind_change_time = 10.0
@export_range(1, 20, 0.5, "suffix:c") var min_wind_ramp_time = 1.0
@export_range(1, 20, 0.5, "suffix:c") var max_wind_ramp_time = 5.0

var current_wind = 0.0
var wind_tween: Tween

var game_started = false

func enter() -> void:
	game_started = true
	wind_change_timer()

func exit() -> void:
	game_started = false

func wind_change_timer():
	while game_started:
		if wind_tween:
			wind_tween.kill()
		wind_tween = create_tween()
		wind_tween.tween_method(
			owner.apply_wind, 
			current_wind, 
			randf_range(-1, 1), 
			randf_range(min_wind_ramp_time, max_wind_ramp_time)
		)
		await get_tree().create_timer(randf_range(min_wind_change_time, max_wind_change_time)).timeout
