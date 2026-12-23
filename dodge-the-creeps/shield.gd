extends Area2D
signal shield_disappear

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_area_entered(area: Area2D) -> void:
	if area.add_shield():
		shield_disappear.emit()
		queue_free()


func _on_shield_disappear_timer_timeout() -> void:
	shield_disappear.emit()
	queue_free()
