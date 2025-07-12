extends State

@onready var state_machine: GameStateMachine = owner.find_child("GameStateMachine")

@onready var defeat_dialog: Control = owner.find_child("DefeatDialog")
@onready var reset_button: Button = defeat_dialog.find_child("Button")

@onready var tent: Tent = owner.find_child("Tent")
@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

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
