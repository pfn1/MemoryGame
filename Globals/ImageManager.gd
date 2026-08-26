#Global autoload object

extends Node

#actual resource .tres file loaded
#region /// Referenced resources
const TILE_IMAGE_RESOURCE: TileImagesHolder = preload("uid://bswghjn0siq2f")

const FRAME_IMAGES: Array[Texture2D] = [
	preload("uid://c2fpom6qvqhso"),
	preload("uid://bxm8j0l1lnntx"),
	preload("uid://f0kwpi46re4w"),
	preload("uid://cwwoo3m4h76mm")
]
#endregion





var tiles_arr = TILE_IMAGE_RESOURCE.tileImages

func get_random_frame() -> Texture2D:
	return FRAME_IMAGES.pick_random()

func get_random_image_item() -> Texture2D:
	return tiles_arr.pick_random()
	
func shuffle_images() -> void:
	tiles_arr.shuffle()
	
func get_image_index(index: int) -> Texture2D:
	if index > tiles_arr.size() or index < 0:
		printerr("Index out of bounds: ", index)
	return tiles_arr[index]
	
