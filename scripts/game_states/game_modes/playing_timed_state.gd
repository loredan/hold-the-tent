class_name PlayingTimedState
extends PlayingState

@export var progressBar: GameProgressBar
@export var game_time: int = 30

var game_timer: SceneTreeTimer

func enter() -> void:
	super.enter()
	game_timer = get_tree().create_timer(game_time)
	game_timer.timeout.connect(_on_game_timer_finished)
	progressBar.update_progress(0)
	progressBar.visible = true
	
func update(delta: float):
	super.update(delta)
	progressBar.update_progress((game_time - game_timer.time_left) / game_time)
	
func exit() -> void:
	super.exit()
	game_timer.timeout.disconnect(_on_game_timer_finished)
	progressBar.visible = false