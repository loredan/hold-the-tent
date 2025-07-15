extends State

@export var state_machine: GameStateMachine

@export var defeat_dialog: Control
@onready var reset_button: Button = defeat_dialog.find_child("Button")

@export var tent: Tent
@export var left_rope: Rope
@export var right_rope: Rope

func enter():
	defeat_dialog.visible = true
	reset_button.pressed.connect(_on_reset_pressed)
	
	tent.collapse()
	left_rope.let_go()
	right_rope.let_go()

func exit():
	defeat_dialog.visible = false
	reset_button.pressed.disconnect(_on_reset_pressed)

func _on_reset_pressed():
	tent.reset()
	state_machine.change_state(state_machine.INIT)
