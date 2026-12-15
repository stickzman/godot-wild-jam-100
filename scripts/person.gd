extends Area3D

@export var models: Array[PackedScene]
@onready var placeholderModel := $PlaceholderModel

func _ready() -> void:
	var model = models.pick_random().instantiate() as Node3D
	# Swap the placeholder with the randomly chosen model
	add_child(model)
	placeholderModel.queue_free()

func _on_body_entered(body: Node3D) -> void:
	if (body.name == "Player"):
		attachToBody.call_deferred(body)

func attachToBody(body: Node3D):
	self.reparent(body)