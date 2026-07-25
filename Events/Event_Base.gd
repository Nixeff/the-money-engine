extends Node2D

var time
var interact
var speed
var grace = false
var distance = 1150
@onready var eventWindow = get_parent().get_parent().get_node("%EventWindow")
@onready var timeText = get_node("RemainingTime")

func _process(delta: float) -> void:
	var direction = Vector2.LEFT
	position += direction * speed * delta
	if time <= 0:
		effect()
		queue_free()

func effect():
	print("something")
	
func changeTime(newTime):
	time += newTime
	speed = distance/time

func updateTimeText():
	timeText.text = str(time)

func changeGrace():
	if grace:
		grace = false
		if time > 0:
			changeTime(-(time/2))
	else:
		grace = true 
		if time > 0:
			changeTime(time)
