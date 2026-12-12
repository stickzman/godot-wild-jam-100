extends RigidBody3D

@export var angularSpeed = 40

func _physics_process(delta: float) -> void:
    if Input.is_action_pressed("forward"):
        angular_velocity.x -= angularSpeed * delta
    elif Input.is_action_pressed("back"):
        angular_velocity.x += angularSpeed * delta
    if Input.is_action_pressed("left"):
        angular_velocity.z += angularSpeed * delta
    elif Input.is_action_pressed("right"):
        angular_velocity.z -= angularSpeed * delta