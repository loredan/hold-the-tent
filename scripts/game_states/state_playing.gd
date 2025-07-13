extends State

@export_group("Wind")
@export_range(1, 20, 0.5, "suffix:с") var min_wind_change_time = 2.0
@export_range(1, 20, 0.5, "suffix:с") var max_wind_change_time = 10.0
@export_range(1, 20, 0.5, "suffix:c") var min_wind_ramp_time = 1.0
@export_range(1, 20, 0.5, "suffix:c") var max_wind_ramp_time = 5.0

@export_group("")
@export var game_time = 30

var current_wind = 0.0
var wind_tween: Tween

var wind_change_timer_running = false

var game_timer: SceneTreeTimer

@onready var state_machine: GameStateMachine = owner.find_child("GameStateMachine")

@onready var game: Game = owner.find_child("Game")
@onready var controls: Controls = owner.find_child("Controls")
@onready var tent: Tent = owner.find_child("Tent")

@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

@onready var progressBar: GameProgressBar = owner.find_child("ProgressBar")

func enter() -> void:
	tent.is_playing = true
	
	_wind_change_timer()
	
	game_timer = get_tree().create_timer(game_time)
	game_timer.timeout.connect(_on_game_timer_finished)
	progressBar.update_progress(0)
	progressBar.visible = true
	
	controls.left_pull.connect(_on_left_pull)
	controls.left_let_go.connect(_on_left_let_go)
	controls.right_pull.connect(_on_right_pull)
	controls.right_let_go.connect(_on_right_let_go)
	
func update(delta: float):
	progressBar.update_progress((game_time - game_timer.time_left) / game_time)
	if (abs(tent.current_lean) == tent.max_lean):
		state_machine.change_state(state_machine.DEFEAT)

func exit() -> void:
	tent.is_playing = false
	
	wind_change_timer_running = false
	if wind_tween:
		wind_tween.kill()
	wind_tween = get_tree().create_tween()
	wind_tween.tween_property(self, "current_wind", 0, 3)
	wind_tween.parallel().tween_method(game.apply_wind, current_wind, 0, 3)
	
	game_timer.timeout.disconnect(_on_game_timer_finished)
	progressBar.visible = false
	
	controls.left_pull.disconnect(_on_left_pull)
	controls.left_let_go.disconnect(_on_left_let_go)
	controls.right_pull.disconnect(_on_right_pull)
	controls.right_let_go.disconnect(_on_right_let_go)

func _wind_change_timer():
	wind_change_timer_running = true
	
	while wind_change_timer_running:
		if wind_tween:
			wind_tween.kill()
		var target_wind = randf_range(-1, 1)
		var ramp_time = randf_range(min_wind_ramp_time, max_wind_ramp_time)
		wind_tween = get_tree().create_tween()
		wind_tween.tween_property(self, "current_wind", target_wind, ramp_time)
		wind_tween.parallel().tween_method(game.apply_wind, current_wind, target_wind, ramp_time)
		await get_tree().create_timer(randf_range(min_wind_change_time, max_wind_change_time)).timeout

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
