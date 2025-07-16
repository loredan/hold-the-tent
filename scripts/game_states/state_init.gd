extends State

@export var state_machine: GameStateMachine
@export var keyboard_prompt: Control
@export var controls: Controls
@export var settings_button: Button
@export var rain: Rain
@export var wind_sound: LimitedVolumeAudioPlayer
@export var left_rope: Rope
@export var right_rope: Rope
@export var difficulty_manager: DififcultyManager

var left_ready: bool
var right_ready: bool


func enter():
	keyboard_prompt.visible = true
	left_ready = false
	right_ready = false

	rain.start()
	wind_sound.set_volume(0)

	controls.left_pull.connect(_on_left_pull)
	controls.left_let_go.connect(_on_left_let_go)
	controls.right_pull.connect(_on_right_pull)
	controls.right_let_go.connect(_on_right_let_go)
	settings_button.pressed.connect(_on_settings_pressed)
	

func update(_delta: float):
	if (left_ready && right_ready):
		if difficulty_manager.endless_mode:
			state_machine.change_state(state_machine.PLAYING_ENDLESS)
		else:
			state_machine.change_state(state_machine.PLAYING_TIMED)


func exit():
	keyboard_prompt.visible = false

	controls.left_pull.disconnect(_on_left_pull)
	controls.left_let_go.disconnect(_on_left_let_go)
	controls.right_pull.disconnect(_on_right_pull)
	controls.right_let_go.disconnect(_on_right_let_go)
	settings_button.pressed.disconnect(_on_settings_pressed)


func _on_left_pull():
	left_ready = true
	left_rope.pull()


func _on_left_let_go():
	left_ready = false
	left_rope.let_go()


func _on_right_pull():
	right_ready = true
	right_rope.pull()


func _on_right_let_go():
	right_ready = false
	right_rope.let_go()


func _on_settings_pressed():
	state_machine.change_state(state_machine.SETTINGS)
