extends State

@onready var state_machine: GameStateMachine = owner.find_child("GameStateMachine")

@onready var keyboard_prompt: Control = owner.find_child("KeyboardPrompt")

@onready var controls: Controls = owner.find_child("Controls")

@onready var rain: Rain = owner.find_child("rain")

@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

var left_ready: bool
var right_ready: bool

func enter():
	keyboard_prompt.visible = true
	left_ready = false
	right_ready = false
	
	rain.start()
	
	controls.left_pull.connect(_on_left_pull)
	controls.left_let_go.connect(_on_left_let_go)
	controls.right_pull.connect(_on_right_pull)
	controls.right_let_go.connect(_on_right_let_go)

func update(delta: float):
	if (left_ready && right_ready):
		state_machine.change_state(state_machine.PLAYING)

func exit():
	keyboard_prompt.visible = false
	
	controls.left_pull.disconnect(_on_left_pull)
	controls.left_let_go.disconnect(_on_left_let_go)
	controls.right_pull.disconnect(_on_right_pull)
	controls.right_let_go.disconnect(_on_right_let_go)

func _on_left_pull():
	left_ready = true
	left_rope.pull()

func _on_left_let_go():
	left_ready = false
	left_rope.let_go()

func _on_right_pull():
	right_ready = true
	right_rope.pull()

func _on_right_let_go():
	right_ready = false
	right_rope.let_go()
