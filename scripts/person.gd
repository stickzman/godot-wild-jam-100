extends Area3D

@onready var animPlayer: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	rotate_y(randf_range(0.0, TAU))
	animPlayer.play("idle")

func _on_body_entered(body: Node3D) -> void:
	if (body.name == "Player"):
		set_deferred("monitorable", false)
		set_deferred("monitoring", false)
		attachToBody.call_deferred(body)

func attachToBody(body: Node3D):
	animPlayer.stop(true)
	self.reparent(body)