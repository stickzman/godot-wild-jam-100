extends Node3D

@export var models: Array[PackedScene]
@onready var placeholderModel := $PlaceholderModel

func _ready() -> void:
	var model = models.pick_random().instantiate() as Node3D
	# Swap the placeholder with the randomly chosen model
	add_child(model)
	placeholderModel.queue_free()
