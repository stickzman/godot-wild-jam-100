extends Marker3D

@export var mouseSensitivity := 0.005
@export_range(-90.0, 0.0, 0.1, "radians_as_degrees") var minVerticalAngle = - PI / 5
@export_range(0.0, 90.0, 0.1, "radians_as_degrees") var maxVerticalAngle = PI / 5

var paused = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if !paused and event is InputEventMouseMotion:
		rotation.y -= event.relative.x * mouseSensitivity
		rotation.y = wrapf(rotation.y, 0.0, TAU)
		rotation.x -= event.relative.y * mouseSensitivity
		rotation.x = clamp(rotation.x, minVerticalAngle, maxVerticalAngle)
		
	if (event.is_action_pressed("toggle_mouse_capture")):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			paused = false
