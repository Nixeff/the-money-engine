extends "res://Events/event_base.gd"

func _ready() -> void:
	time = 10
	speed = distance/time

func effect():
	super()
	eventWindow.spawn_event("Mafia")

func _on_timer_timeout() -> void:
	time -= 1
	updateTimeText()
	distance -= speed
