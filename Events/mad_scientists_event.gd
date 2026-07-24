extends "res://Events/event_base.gd"

var madEvent

func _ready() -> void:
	time = 10
	speed = distance/time
	madEvent = eventWindow.get_child(0)

func effect():
	super()
	eventWindow.spawn_event("Mad")

func _on_timer_timeout() -> void:
	time -= 1
	distance -= speed
