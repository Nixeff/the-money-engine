extends "res://Events/Event_Base.gd"

func _ready() -> void:
	time = 5
	speed = 150
	takeMoney = 5
	player = get_parent().get_parent().get_node("%Player")

func _on_event_timer_ready() -> void:
	get_node("EventTimer").start()

func _on_event_timer_timeout() -> void:
	time -= 1
	
