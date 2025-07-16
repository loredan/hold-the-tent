class_name SettingsState
extends State

@export var state_machine: GameStateMachine

@export var settings_ui: Control
@onready var difficulty_buttons: VBoxContainer = settings_ui.find_child("Buttons")
@onready var back_button: Button = settings_ui.find_child("BackButton")

@export var difficulty_manager: DififcultyManager

func enter() -> void:
	settings_ui.visible = true
	
	back_button.pressed.connect(_on_back_button_pressed)
	
	for button in difficulty_buttons.get_children():
		button.queue_free()
		
	var button_group = ButtonGroup.new()
	for index in difficulty_manager.difficulty_settings.difficulty_levels.size():
		var button: DifficultyButton = preload("res://difficulty_button.tscn").instantiate()
		button.setup(index)
		button.text = difficulty_manager.difficulty_settings.difficulty_levels[index].name
		button.set_button_group(button_group)
		button.button_pressed = index == difficulty_manager.selected_difficulty
		button.pressed.connect(_on_button_pressed.bind(button))
		difficulty_buttons.add_child(button)
	
func exit() -> void:
	settings_ui.visible = false
	back_button.pressed.disconnect(_on_back_button_pressed)
	
func _on_button_pressed(button: DifficultyButton):
	difficulty_manager.apply_difficulty(button.difficulty_index)
	
func _on_back_button_pressed():
	state_machine.change_state(state_machine.INIT)
