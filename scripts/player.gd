extends RigidBody3D

@export var cameraPivot: Marker3D
@export var angularSpeed := 40.0
@export var growthAmount := 0.02

@onready var remoteTransform: RemoteTransform3D = $RemoteTransform3D
@onready var collisionSphere: SphereShape3D = $CollisionShape3D.shape

# Track attached people to de-duplicate enter/exit signal calls
var attachedPeople: Array[Area3D] = []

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


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area not in attachedPeople:
		collisionSphere.radius += growthAmount
		attachedPeople.append(area)
