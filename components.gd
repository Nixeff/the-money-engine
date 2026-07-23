extends Node

var components = get_children() 
var timer

func addTime(amount):
	components = get_children() 
	for child in components:
		child.addTimer(1)

func _on_component_timer_timeout() -> void:
	addTime(0.05)


func _on_component_timer_ready() -> void:
	timer = get_node("%ComponentTimer")
	timer.start()
