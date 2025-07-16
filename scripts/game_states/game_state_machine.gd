class_name GameStateMachine
extends Node

enum { INIT, SETTINGS, PLAYING_TIMED, PLAYING_ENDLESS, VICTORY, DEFEAT, DEFEAT_ENDLESS }
var current_state: State

@onready var states_map: Dictionary = {
	INIT: $States/InitState,
	SETTINGS: $States/SettingsState,
	PLAYING_TIMED: $States/PlayingTimedState,
	PLAYING_ENDLESS: $States/PlayingEndlessState,
	VICTORY: $States/VictoryState,
	DEFEAT: $States/DefeatState,
	DEFEAT_ENDLESS: $States/DefeatEndlessState
}

func _ready() -> void:
	change_state(INIT)

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func change_state(new_state_key: int) -> void:
	if current_state:
		current_state.exit()
	
	current_state = states_map[new_state_key]
	current_state.enter()
