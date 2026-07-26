extends "res://Events/event_base.gd"


func _ready() -> void:
	time = 20
	remainingTime = time
	speed = distance/time
	interact = get_parent().get_parent().get_node("%Player")

func effect():
	super()
	interact.takeMoney(floor(interact.getMoney()/3))
