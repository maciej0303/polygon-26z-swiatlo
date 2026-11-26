extends MarginContainer

@export var run_manager:RunManager
@export var restart_button: Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var MOVEMENT_TEST:PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MOVEMENT_TEST = load("uid://bb5wnqwbxk57d")
	if run_manager:
		run_manager.base_death.connect(_on_base_death, CONNECT_ONE_SHOT)
	
	restart_button.pressed.connect(SceneSwitcher.switch_to_packed.bind(MOVEMENT_TEST), CONNECT_ONE_SHOT)

func _on_base_death() -> void:
	animation_player.play(&"show")
	await animation_player.animation_finished
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
