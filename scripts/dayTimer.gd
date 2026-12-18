extends Timer


func _on_timeout() -> void:
	print("GAME OVER")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true