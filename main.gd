extends Node2D
var timeBetweenUpdates = 1
var timeRemaining = timeBetweenUpdates
var currentFrame = 0
@onready var Background = get_node("Background")

func _on_component_timer_timeout() -> void:
	timeRemaining -= 0.1
	if(timeRemaining < 0):
		if(currentFrame == 2):
			currentFrame = 0
		else:
			currentFrame+=1
		Background.set_frame(currentFrame)
		timeRemaining = timeBetweenUpdates
