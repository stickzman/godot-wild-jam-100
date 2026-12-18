extends Node3D

@export var scoreLabel: Label

var score = 0
var pointsPerPerson = 10

func _ready() -> void:
	var people = get_tree().get_nodes_in_group("People")
	for person in people:
		person.body_entered.connect(personCollision)

func personCollision(body: Node3D):
	if body.name != "Player": return
	score += pointsPerPerson
	scoreLabel.text = "Score: %s" % score
