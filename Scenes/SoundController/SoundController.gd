extends Node

@export var main_menu_music: AudioStream
@export var game_music: AudioStream
@export var click_effect: AudioStream
@export var tile_effect: AudioStream
@export var game_over_effect: AudioStream

@onready var music: AudioStreamPlayer = $Music
@onready var effect: AudioStreamPlayer = $Effect

func _ready() -> void:
	SignalHub.on_level_selected_signal.connect(on_level_selected)
	SignalHub.on_exit_level_pressed_signal.connect(on_exit_level)
	SignalHub.on_tile_selected_signal.connect(on_tile_selected)
	SignalHub.on_gameover_signal.connect(game_over)
	on_exit_level()
#signal on_level_selected_signal(level_setting: LevelSetting)
#signal on_exit_level_pressed
#signal on_tile_selected_signal(tile: MemoryTile)
#signal on_gameover_signal(moves_taken: int)

func play_music(stream: AudioStream) -> void:
	music.stream = stream
	music.play()
	
func play_effect(stream: AudioStream) -> void:
	effect.stream = stream
	effect.play()
	
func on_level_selected(_level: LevelSetting) -> void:
	play_effect(click_effect)
	play_music(game_music)

func on_exit_level() -> void:
	play_effect(click_effect)
	play_music(main_menu_music)
	
func on_tile_selected(_tile: MemoryTile) -> void:
	play_effect(tile_effect)

func game_over(_moves: int) -> void:
	play_effect(game_over_effect)
