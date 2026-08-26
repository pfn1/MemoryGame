class_name TileImagesHolder #script
extends Resource 
#This inheritence makes this class a resource type
#This script defines the data container resource
#This makes the class accessible as a resource 
#when creating a resource

#exporting the array of Texture2D resource for drag and drop of images
#When exported, the resource details will be on the resource file itself
#It won't be on the script inspector
@export var tileImages: Array[Texture2D] = []
