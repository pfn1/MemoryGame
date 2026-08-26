class_name Scorer

extends Node

@onready var reveal_timer: Timer = $RevealTimer
@onready var pair_sound: AudioStreamPlayer = $PairSound

static var SelectionEnabled: bool = true

var _clicked_tiles: Array[MemoryTile]
var _pairs_made: int = 0
var _target_pairs: int = 99
var _total_moves_made: int = 0

func _ready() -> void:
	SignalHub.on_tile_selected_signal.connect(on_tile_selected)
	#SignalHub.on_level_selected_signal.connect(set_target_pairs)
	SignalHub.on_exit_level_pressed_signal.connect(on_exit_pressed)
	#SignalHub.on_gameover_signal.connect(pass)

#func set_target_pairs(level_setting: LevelSetting) -> void:
	#_target_pairs = level_setting.target_pairs
	
func clear_new_game(target_pairs: int) -> void:
	_clicked_tiles.clear()
	SelectionEnabled = true
	_pairs_made = 0
	_total_moves_made = 0
	_target_pairs = target_pairs

func get_pairs_str() -> String:
	return "%d" % _pairs_made

func get_total_moves_str() -> String:
	return "%d" % _total_moves_made

func process_pair() -> void:
	if _clicked_tiles.size() != 2: return
	SelectionEnabled = false
	reveal_timer.start()
	check_pair_match()
	_total_moves_made += 1


func check_pair_match() -> void:
	if _clicked_tiles[0].matches_other_tile(_clicked_tiles[1]):
		#print("Within Scorer script: Match found")
		_clicked_tiles[0].kill_on_pair()
		_clicked_tiles[1].kill_on_pair()
		_pairs_made += 1
		pair_sound.play()

func on_tile_selected(tile: MemoryTile) -> void:
	if !SelectionEnabled: return
	_clicked_tiles.append(tile)
	process_pair()

func _on_reveal_timer_timeout() -> void:
	for tile in _clicked_tiles:
		tile.reveal(false)
	#SelectionEnabled = true
	check_game_over()
	_clicked_tiles.clear()
	
func check_game_over() -> void:
	#print("pairs made %d\n" % _pairs_made)
	#print("Within Scorer.gd target pairs  %d\n" % _target_pairs)
	if _pairs_made != _target_pairs:
		SelectionEnabled = true
	else:
		SignalHub.emit_on_gameover_signal(_total_moves_made)

func on_exit_pressed() -> void:
	reveal_timer.stop()
	SelectionEnabled = true
	_clicked_tiles.clear()
