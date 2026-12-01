extends SubViewport


@onready var texture_rect: TextureRect = $TextureRect
@onready var back_buffer_copy: BackBufferCopy = $BackBufferCopy
@onready var color_rect: ColorRect = $ColorRect
@onready var back_buffer_copy_2: BackBufferCopy = $BackBufferCopy2
@onready var color_rect_2: ColorRect = $ColorRect2
@onready var camera_blur_viewport: SubViewport = %CameraBlurViewport
@onready var blur_camera: Camera3D = %BlurCamera

@export_range(1, 12) var pass_count : int = 8


func _ready() -> void:
	_update_blur_viewport_sizes()
	_unroll_rect_loop()
	get_tree().root.size_changed.connect(_update_blur_viewport_sizes)


func _process(_delta: float) -> void:
	print("FPS: ", Engine.get_frames_per_second())
	var main_camera := get_tree().root.get_camera_3d()
	if main_camera:
		blur_camera.transform = main_camera.global_transform
		blur_camera.fov = main_camera.fov
		blur_camera.keep_aspect = main_camera.keep_aspect
		blur_camera.projection = main_camera.projection
		blur_camera.near = main_camera.near
		blur_camera.far = main_camera.far
		blur_camera.attributes = main_camera.attributes


func _update_blur_viewport_sizes():
	size = get_tree().root.size
	camera_blur_viewport.size = get_tree().root.size


func _unroll_rect_loop():
	var current_mult = 1
	for i in range(1, pass_count):
		var new_buffer:BackBufferCopy = back_buffer_copy.duplicate()
		var new_rect:ColorRect = color_rect.duplicate()
		new_rect.material = color_rect.material.duplicate()
		current_mult *= 2
		new_rect.material.set_shader_parameter("multiplier", current_mult)
		add_child(new_buffer)
		add_child(new_rect)
		
