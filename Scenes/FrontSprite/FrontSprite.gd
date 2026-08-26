extends TextureRect

var tween_toggle: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#tween_toggle = false
	#SignalHub.on_level_selected_Signal.connect(stop_tween)
	set_random_image()
	run_tween()
	
func set_random_image() -> void:
	texture = ImageManager.get_random_image_item()
	
func get_random_spin_time() -> float:
	return randf_range(1.0 , 2.0)

func get_random_rotation() -> float:
	#return (randf_range(0,  2 * PI))
	return (randf_range(-360, 360))


#FIXME recursion solution in place due to problem with rotation
func run_tween() -> void:
	var tween: Tween = create_tween()
	#if(tween_toggle == true):
		#tween.stop()
	#blank argument to set_loops() makes tweens loop infinitely
	tween.tween_property(self, "scale", Vector2(0.05, 0.05), 1.0)
	tween.tween_callback(set_random_image)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 1.0)
	tween.tween_property(self, "rotation_degrees", get_random_rotation(), get_random_spin_time())
	tween.tween_interval(.05)
	tween.tween_callback(run_tween)
	
#func stop_tween(level_setting: LevelSetting) -> void:
	#tween_toggle = true
