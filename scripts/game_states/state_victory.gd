extends State

@onready var state_machine: GameStateMachine = owner.find_child("GameStateMachine")

@onready var victory_dialog: Control = owner.find_child("VictoryDialog")
@onready var reset_button: Button = victory_dialog.find_child("Button")

@onready var rain: Rain = owner.find_child("rain")

@onready var tent: Tent = owner.find_child("Tent")

@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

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
