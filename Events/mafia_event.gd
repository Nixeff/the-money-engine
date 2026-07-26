extends "res://Events/event_base.gd"

func _ready() -> void:
	time = 20
	remainingTime = time
	speed = distance/time

func effect():
	super()
	eventWindow.spawn_event("Mafia")
