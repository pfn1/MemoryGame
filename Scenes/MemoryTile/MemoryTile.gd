class_name MemoryTile
extends TextureButton

#region /// onready variables references to node
@onready var frame_image: TextureRect = $FrameImage
@onready var item_image: TextureRect = $ItemImage
#endregion

var tile_image: Texture2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reveal(false)

func setup_tile(image: Texture2D, frame: Texture2D) -> void:
	item_image.texture = image
	frame_image.texture = frame

func matches_other_tile(other: MemoryTile) -> bool:
	#print("method called within MemoryTile to check for matches: ")
	#print("Comparison = ", other != self and other.item_image.texture == item_image.texture)
	return other != self and other.item_image.texture == item_image.texture

func kill_on_pair() -> void:
	z_index = 10
	disabled = true
	#modulate = Color.TRANSPARENT
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "rotation_degrees", 720, 0.5)
	tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.5)
	tween.set_parallel(false)
	tween.tween_interval(0.5)
	tween.tween_property(self, "modulate", Color.TRANSPARENT, 0.2)
	

func reveal(r: bool) -> void:
	frame_image.visible = r
	item_image.visible = r

func _on_pressed() -> void:
	if !Scorer.SelectionEnabled:
		return
	reveal(true)
	SignalHub.emit_on_tile_selected(self)
