extends "res://Events/event_base.gd"


func _ready() -> void:
	time = 10
	speed = distance/time
	interact = get_parent().get_parent().get_node("%Player")

func effect():
	super()
	interact.takeMoney(floor(interact.getMoney()/3))

func _on_timer_timeout() -> void:
	time -= 1
	updateTimeText()
	distance -= speed
