extends Node2D

var time
const speed = 100

func _ready() -> void:
	time = 5
	

func _process(delta: float) -> void:
	if time <= 0:
		queue_free()

func _on_event_timer_ready() -> void:
	%EventTimer.start()

func _on_event_timer_timeout() -> void:
	time -= 1
