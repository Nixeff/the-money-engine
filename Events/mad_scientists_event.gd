extends "res://Events/event_base.gd"

var componentTypes

func _ready() -> void:
	time = 10
	speed = distance/time
	interact = get_parent().get_parent().get_node("%Components")
	componentTypes = ["Small", "Medium", "Large"]

func effect():
	super()
	interact.createComponent(componentTypes[randi_range(0,2)])

func _on_timer_timeout() -> void:
	time -= 1
	distance -= speed
