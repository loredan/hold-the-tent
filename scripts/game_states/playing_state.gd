class_name PlayingState
extends State

@export_group("Refs")
@export var state_machine: GameStateMachine

@export var controls: Controls
@export var tent: Tent
@export var rain: Rain
@export var wind_sound: LimitedVolumeAudioPlayer

@export var left_rope: Rope
@export var right_rope: Rope

@export var difficulty_manager: DififcultyManager

@export_group("Wind")
@export_range(1, 20, 0.5, "suffix:с") var min_wind_change_time = 2.0
@export_range(1, 20, 0.5, "suffix:с") var max_wind_change_time = 10.0
@export_range(1, 20, 0.5, "suffix:c") var min_wind_ramp_time = 1.0
@export_range(1, 20, 0.5, "suffix:c") var max_wind_ramp_time = 5.0
@export var high_wind_change_time_multiplier: float = 0.5
var max_wind = 0.3

var current_wind = 0.0
var wind_tween: Tween

var wind_change_timer_running = false

func enter() -> void:
	tent.is_playing = true

	var difficulty_level: DifficultyLevel = difficulty_manager.get_selected_difficulty_level()
	max_wind = difficulty_level.max_wind
	rain.max_rain = difficulty_level.max_rain
	
	_wind_change_timer()
	
	controls.left_pull.connect(_on_left_pull)
	controls.left_let_go.connect(_on_left_let_go)
	controls.right_pull.connect(_on_right_pull)
	controls.right_let_go.connect(_on_right_let_go)
	
func update(_delta: float):
	if (abs(tent.current_lean) == tent.max_lean):
		_defeat()

func exit() -> void:
	tent.is_playing = false
	
	wind_change_timer_running = false
	if wind_tween:
		wind_tween.kill()
	wind_tween = get_tree().create_tween()
	wind_tween.tween_method(apply_wind, current_wind, 0, 3)
	
	controls.left_pull.disconnect(_on_left_pull)
	controls.left_let_go.disconnect(_on_left_let_go)
	controls.right_pull.disconnect(_on_right_pull)
	controls.right_let_go.disconnect(_on_right_let_go)

func apply_wind(wind: float):
	current_wind = wind
	rain.set_rain_angle(rain.max_rain_angle * wind)
	tent.wind_force = wind
	wind_sound.set_volume(abs(wind))

func _wind_change_timer():
	wind_change_timer_running = true
	
	while wind_change_timer_running:
		if wind_tween:
			wind_tween.kill()
		var target_wind = randf_range(-max_wind, max_wind)
		var ramp_time = randf_range(min_wind_ramp_time, max_wind_ramp_time)
		wind_tween = get_tree().create_tween()
		wind_tween.tween_method(apply_wind, current_wind, target_wind, ramp_time)
		await get_tree().create_timer(randf_range(
			#Уменьшить интервал смены ветра линейно до high_wind_change_time_multiplier раз при самом сильном ветре
			min_wind_change_time * ((high_wind_change_time_multiplier - 1) * target_wind + 1), 
			max_wind_change_time * ((high_wind_change_time_multiplier - 1) * target_wind + 1)
		)).timeout
		
func _defeat():
	pass

func _on_left_pull():
	tent.left_pulling = true
	left_rope.pull()

func _on_left_let_go():
	tent.left_pulling = false
	left_rope.let_go()

func _on_right_pull():
	tent.right_pulling = true
	right_rope.pull()

func _on_right_let_go():
	tent.right_pulling = false
	right_rope.let_go()

func _on_game_timer_finished():
	state_machine.change_state(state_machine.VICTORY)
