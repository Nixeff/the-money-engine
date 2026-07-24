extends "res://Events/event_base.gd"


func _ready() -> void:
	time = 20
	speed = distance/time
	interact = get_parent().get_parent().get_node("%Components")

func effect():
	super()
	interact.createComponent("Small")

func _on_timer_timeout() -> void:
	time -= 1
	distance -= speed
