class_name Game
extends Control

#since MemoryTile is not instantiated as child on the node
#Reference is needed to instantiate by code
const MEMORY_TILE: PackedScene = preload("uid://by8g2u58ul2dg")

@onready var grid_container: GridContainer = $HB/GridContainer
@onready var scorer: Scorer = $Scorer
@onready var pairs_count_label: Label = $HB/VB/HB2/PairsCountLabel
@onready var moves_count_label: Label = $HB/VB/HB/MovesCountLabel
@onready var game_over_ui: GameOverUi = $MarginContainer/GameOverUi

var _target_pairs: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#This signal connection passes an argument level_setting resource data container
	SignalHub.on_level_selected_signal.connect(level_selected)
	SignalHub.on_gameover_signal.connect(_on_game_over)
	#new() is used for creating object of a class
	#instantiate() is used for creating instance of a scene

#another way to do this is through signals
#But here its demonstrated as process which is updated per frame
func _process(_delta: float) -> void:
	pairs_count_label.text = scorer.get_pairs_str() + " / " + str(_target_pairs)
	moves_count_label.text = scorer.get_total_moves_str()
	
func level_selected(level_setting: LevelSetting) -> void:
	print("Within game Scene: ", level_setting)
	create_tiles(level_setting)
	_target_pairs = level_setting.target_pairs
	print("Target Pairs: ", _target_pairs)
	#scorer._target_pairs = _target_pairs
	scorer.clear_new_game(_target_pairs)

func create_tiles(level_setting: LevelSetting) -> void:
	var level_images: LevelDataSelector = LevelDataSelector.new()
	var frame_image: Texture2D = ImageManager.get_random_frame()
	#images have been shuffled from the get_images_for_level
	var level_images_arr: Array[Texture2D] = level_images.get_images_for_level(level_setting)
	grid_container.columns = level_setting.cols
	for image in level_images_arr:
		var tile: MemoryTile = MEMORY_TILE.instantiate()
		#tile.texture_pressed = level_images_arr[i]
		
		grid_container.add_child(tile)
		tile.setup_tile(image, frame_image)
		

func _on_exit_button_pressed() -> void:
	for t in grid_container.get_children():
		t.queue_free()
	SignalHub.emit_exit_level()
	game_over_ui.visible = false

func _on_game_over(_moves_made: int) -> void:
	game_over_ui.visible = true
	
