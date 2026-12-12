extends RigidBody3D

@export var speed = 40

func _physics_process(delta: float) -> void:
    if Input.is_action_pressed("forward"):
        angular_velocity.x -= speed * delta
    elif Input.is_action_pressed("back"):
        angular_velocity.x += speed * delta
    if Input.is_action_pressed("left"):
        angular_velocity.z += speed * delta
    elif Input.is_action_pressed("right"):
        angular_velocity.z -= speed * delta