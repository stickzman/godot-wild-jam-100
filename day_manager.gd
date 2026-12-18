extends Node3D

@export var scoreLabel: Label
@export var multLabel: Label
@export var addScoreLabel: Label
@onready var scoreAnimPlayer: AnimationPlayer = $ScoreAnimationPlayer
@onready var multAnimPlayer: AnimationPlayer = $MultAnimationPlayer

var score = 0
var multiplier = 1
var lastScoreMS = 0
var pointsPerPerson = 10
var scoreMulitplierTimeoutMS = 1000
var baseMultFontSize = 40

func _ready() -> void:
	multLabel.text = ""
	addScoreLabel.text = ""
	var people = get_tree().get_nodes_in_group("People")
	for person in people:
		person.body_entered.connect(personCollision)

func personCollision(body: Node3D):
	if body.name != "Player": return

	var currTimeMS = Time.get_ticks_msec()
	if currTimeMS - lastScoreMS > scoreMulitplierTimeoutMS:
		multiplier = 1
	else:
		multiplier += 1
	lastScoreMS = currTimeMS

	score += pointsPerPerson * multiplier
	addScoreLabel.text = "+%s" % (pointsPerPerson * multiplier)
	scoreAnimPlayer.stop(true)
	scoreAnimPlayer.play("score_fade", )
	if multiplier > 1:
		multLabel.text = "x%s" % multiplier
	else:
		multLabel.text = ""
	multLabel.label_settings.font_size = baseMultFontSize + (multiplier * 5)
	multAnimPlayer.stop(true)
	multAnimPlayer.play("mult_fade")
	scoreLabel.text = "Score: %s" % score
