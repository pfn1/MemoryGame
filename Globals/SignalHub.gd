extends Node


#region /// Signals
signal on_level_selected_signal(level_setting: LevelSetting)
signal on_exit_level_pressed_signal
signal on_tile_selected_signal(tile: MemoryTile)
signal on_gameover_signal(moves_taken: int)
#endregion

func emit_level_selected(level_setting: LevelSetting) -> void:
	on_level_selected_signal.emit(level_setting)

func emit_exit_level() -> void:
	on_exit_level_pressed_signal.emit()
	
func emit_on_tile_selected(tile: MemoryTile) -> void:
	on_tile_selected_signal.emit(tile)
	
func emit_on_gameover_signal(moves_taken: int) -> void:
	on_gameover_signal.emit(moves_taken)
