extends State

@export_range(1, 20, 0.5, "suffix:с") var min_wind_change_time = 2.0
@export_range(1, 20, 0.5, "suffix:с") var max_wind_change_time = 10.0
@export_range(1, 20, 0.5, "suffix:c") var min_wind_ramp_time = 1.0
@export_range(1, 20, 0.5, "suffix:c") var max_wind_ramp_time = 5.0

var current_wind = 0.0
var wind_tween: Tween

var wind_change_timer_running = false

@onready var state_machine: GameStateMachine = owner.find_child("GameStateMachine")

@onready var controls: Controls = owner.find_child("Controls")
@onready var tent: Tent = owner.find_child("Tent")

@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

func enter() -> void:
	tent.is_playing = true
	
	_wind_change_timer()
	
	controls.left_pull.connect(_on_left_pull)
	controls.left_let_go.connect(_on_left_let_go)
	controls.right_pull.connect(_on_right_pull)
	controls.right_let_go.connect(_on_right_let_go)
	
func update(delta: float):
	if (abs(tent.current_lean) == tent.max_lean):
		state_machine.change_state(state_machine.DEFEAT)

func exit() -> void:
	tent.is_playing = false
	
	wind_change_timer_running = false
	
	controls.left_pull.disconnect(_on_left_pull)
	controls.left_let_go.disconnect(_on_left_let_go)
	controls.right_pull.disconnect(_on_right_pull)
	controls.right_let_go.disconnect(_on_right_let_go)

func _wind_change_timer():
	wind_change_timer_running = true
	
	while wind_change_timer_running:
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
