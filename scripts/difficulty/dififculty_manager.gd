class_name DififcultyManager
extends Node

@export var difficulty_settings: DifficultySettings

@export_group("Refs") 
@export var playing_timed_state: PlayingTimedState
@export var rain: Rain

var selected_difficulty: int

func _ready() -> void:
	apply_difficulty(0)

func apply_difficulty(index: int):
	selected_difficulty = index
	var difficulty_level: DifficultyLevel = difficulty_settings.difficulty_levels[index]
	
	playing_timed_state.max_wind = difficulty_level.max_wind
	playing_timed_state.game_time = difficulty_level.game_time

	rain.max_rain = difficulty_level.max_rain
