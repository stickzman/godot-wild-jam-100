extends Label

@export var timer: Timer

func _process(_delta: float) -> void:
	text = "%0.2f" % timer.time_left


func _on_timer_timeout() -> void:
	text = "0.00"
