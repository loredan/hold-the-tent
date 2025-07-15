class_name SettingsState
extends State

@export var state_machine: GameStateMachine

@export var settings_ui: Control
@onready var difficulty_buttons: VBoxContainer = settings_ui.find_child("Buttons")

@export var difficulty_manager: DififcultyManager

func enter() -> void:
	settings_ui.visible = true
	
	for button in difficulty_buttons.get_children():
		button.queue_free()
		
	for index in difficulty_manager.difficulty_settings.difficulty_levels.size():
		var button: DifficultyButton = preload("res://difficulty_button.tscn").instantiate()
		button.setup(index)
		button.text = difficulty_manager.difficulty_settings.difficulty_levels[index].name
		button.pressed.connect(_on_button_pressed.bind(button))
		difficulty_buttons.add_child(button)
	
func exit() -> void:
	settings_ui.visible = false
	
func _on_button_pressed(button: DifficultyButton):
	difficulty_manager.apply_difficulty(button.difficulty_index)
	state_machine.change_state(state_machine.INIT)
