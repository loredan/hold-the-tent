@tool
class_name DifficultyLevel
extends Resource

@export var name: String
@export_range(0, 1) var max_wind: float
@export_range(0, 1) var max_rain: float
@export var game_time: int
