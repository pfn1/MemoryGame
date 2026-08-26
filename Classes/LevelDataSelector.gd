class_name LevelDataSelector

func get_images_for_level(level_setting: LevelSetting) -> Array[Texture2D]:
	ImageManager.shuffle_images()
	var selected_images: Array[Texture2D] = []
	
	#target.pairs is half of total tiles
	for i in range(level_setting.target_pairs):
		#add the image twice in the resulting array
		#the array ends upthe same size as total tiles
		selected_images.append(ImageManager.get_image_index(i))
		selected_images.append(ImageManager.get_image_index(i))

	selected_images.shuffle()
	return selected_images
