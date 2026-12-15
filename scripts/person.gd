extends Area3D

@onready var collisionShape3D: CollisionShape3D = $CollisionShape3D

func _on_body_entered(body: Node3D) -> void:
	if (body.name == "Player"):
		set_deferred("monitorable", false)
		set_deferred("monitoring", false)
		attachToBody.call_deferred(body)

func attachToBody(body: Node3D):
	self.reparent(body)