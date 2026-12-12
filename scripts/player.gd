extends RigidBody3D

@export var angular_speed = 40

func _physics_process(delta: float) -> void:
    if Input.is_action_pressed("forward"):
        angular_velocity.x -= angular_speed * delta
    elif Input.is_action_pressed("back"):
        angular_velocity.x += angular_speed * delta
    if Input.is_action_pressed("left"):
        angular_velocity.z += angular_speed * delta
    elif Input.is_action_pressed("right"):
        angular_velocity.z -= angular_speed * delta