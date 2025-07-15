extends State

@export var state_machine: GameStateMachine

@export var victory_dialog: Control
@onready var reset_button: Button = victory_dialog.find_child("Button")

@export var rain: Rain

@export var tent: Tent

@export var left_rope: Rope
@export var right_rope: Rope

func enter():
	victory_dialog.visible = true
	reset_button.pressed.connect(_on_reset_pressed)
	
	rain.stop()
	
	left_rope.let_go()
	right_rope.let_go()
	tent.restore()

func exit():
	victory_dialog.visible = false
	reset_button.pressed.disconnect(_on_reset_pressed)

func _on_reset_pressed():
	state_machine.change_state(state_machine.INIT)
