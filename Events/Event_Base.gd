extends Node2D

var time
var remainingTime = 0
var interact
var speed
var grace = false
var distance = 1150
@onready var eventWindow = get_parent().get_parent().get_node("%EventWindow")
@onready var componentTimer = get_parent().get_parent().get_node("%ComponentTimer")
@onready var timeText = get_node("RemainingTime")

func _process(delta: float) -> void:
	var direction = Vector2.LEFT
	position += direction * speed * delta
	if remainingTime <= 0:
		effect()
		queue_free()

func effect():
	print("something")

func takeTime():
	remainingTime -= 1
	updateTimeText()
	distance -= speed
	
func changeTime(newTime):
	time += newTime
	speed = distance/time

func updateTimeText():
	timeText.text = str(remainingTime)

func changeGrace():#
	
	if grace:
		grace = false
		speed = speed *2
	else:
		grace = true 
		speed = speed/2
	
