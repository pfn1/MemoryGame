extends TextureButton

@export var level_setting: LevelSetting
@onready var label: Label = $Label

func _ready() -> void:
	#call the level setting object and type cast to string
	#This automatically calls the private _to_string() method
	#Of the LevelSetting Object
	label.text = str(level_setting)
	
	#label.text = level_setting._to_string()

func _on_pressed() -> void:
	SignalHub.emit_level_selected(level_setting)
