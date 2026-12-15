extends RigidBody3D

@export var cameraPivot: Marker3D
@export var angularSpeed = 40

@onready var remoteTransform: RemoteTransform3D = $RemoteTransform3D

func _ready() -> void:
	remoteTransform.remote_path = cameraPivot.get_path()

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("forward"):
		angular_velocity -= cameraPivot.transform.basis.x * angularSpeed * delta
	elif Input.is_action_pressed("back"):
		angular_velocity += cameraPivot.transform.basis.x * angularSpeed * delta

	if Input.is_action_pressed("left"):
		angular_velocity += cameraPivot.transform.basis.z * angularSpeed * delta
	elif Input.is_action_pressed("right"):
		angular_velocity -= cameraPivot.transform.basis.z * angularSpeed * delta
