class_name PlayingEndlessState
extends PlayingState

@export var endless_ui: Control

@onready var back_button: Button = endless_ui.find_child("BackButton")
@onready var timer: Label = endless_ui.find_child("Timer")

var elapsed_time: float


func enter() -> void:
	super.enter()
	elapsed_time = 0
	endless_ui.visible = true

	back_button.pressed.connect(_exit)


func update(delta: float) -> void:
	super.update(delta)
	elapsed_time += delta
	timer.text = str(int(elapsed_time))


func exit() -> void:
	super.exit()
	endless_ui.visible = false

	back_button.pressed.disconnect(_exit)


func _defeat():
	tent.collapse()
	state_machine.change_state(state_machine.DEFEAT_ENDLESS)
	
func _exit():
	tent.restore()
	state_machine.change_state(state_machine.DEFEAT_ENDLESS)