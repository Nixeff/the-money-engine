extends "res://Events/event_base.gd"

var components
var invComponents = []

func _ready() -> void:
	time = 30
	speed = distance/time

func getRandInvComp():
	if components.size() > 0:
		for comp in components:
			if comp.getTileMap() == "InvMap":
				invComponents.append(comp) 
			if invComponents.size() > 0:
				interact = invComponents[randi_range(0,invComponents.size()-1)]

func effect():
	super()
	components = get_parent().get_parent().get_node("%Components").get_children()
	getRandInvComp()
	if interact != null:
		interact.delete()

func _on_timer_timeout() -> void:
	time -= 1
	updateTimeText()
	distance -= speed
