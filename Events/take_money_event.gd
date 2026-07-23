extends "res://Events/event_base.gd"


func _ready() -> void:
	time = 5
	speed = 150
	interact = get_parent().get_parent().get_node("%Player")

func effect():
	super()
	interact.takeMoney(5)


func _on_event_timer_timeout() -> void:
	time -= 1

func _on_event_timer_ready() -> void:
	get_node("Timer").start()
