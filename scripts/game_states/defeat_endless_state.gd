class_name DefeatEndlessState
extends State

const text: String = "Тент простоял %d секунду"
const text_2: String = "Тент простоял %d секунд"

@export var state_machine: GameStateMachine

@export var rain: Rain

@export var tent: Tent

@export var left_rope: Rope
@export var right_rope: Rope

@export var endless_defeat_dialog: Control
@onready var label: Label = endless_defeat_dialog.find_child("Label")
@onready var reset_button: Button = endless_defeat_dialog.find_child("Button")

@export var endless_playing_state: PlayingEndlessState

func enter() -> void:
	endless_defeat_dialog.visible = true
	
	rain.stop()

	left_rope.let_go()
	right_rope.let_go()
	
	reset_button.pressed.connect(_on_reset_pressed)
	var time: int = int(endless_playing_state.elapsed_time)
	label.text = tr_n(text, text_2, time) % time
	
func exit() -> void:
	endless_defeat_dialog.visible = false
	reset_button.pressed.disconnect(_on_reset_pressed)

func _on_reset_pressed():
	tent.reset()
	state_machine.change_state(state_machine.INIT)
