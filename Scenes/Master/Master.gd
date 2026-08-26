extends Control

@onready var main: Control = $Main
@onready var game: Control = $Game


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_level_selected_signal.connect(level_selected)
	SignalHub.on_exit_level_pressed_signal.connect(exit_level)
	show_game(false)

#executes when the signal -> on_level_selected_Signal is emmited
#The signal passes data argument: LevelSetting, the func must also
#have an argument for receiving the data
func level_selected(level_setting: LevelSetting) -> void:
	print("Within Master Scene: ", level_setting)
	show_game(true)

func show_game(game_scene_visible: bool) -> void:
	game.visible = game_scene_visible
	main.visible = !game_scene_visible

func exit_level() -> void:
	show_game(false)
	
