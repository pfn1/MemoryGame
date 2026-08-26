class_name GameOverUi
extends PanelContainer

@onready var moves_taken_label: Label = $VBoxContainer/MovesTakenLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_gameover_signal.connect(moves_made)

func moves_made(moves_taken: int) -> void:
	moves_taken_label.text = "You took " + str(moves_taken) + " moves. Well done"
