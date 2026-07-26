extends Node2D

var gracetime = 5
var spawntime = 15
var curentEvent
var grace = true
const events = {1: preload("res://Events/IRSEvent.tscn"), 2: preload("res://Events/MadScientistsEvent.tscn"), 3: preload("res://Events/ThiefEvent.tscn"), 4: preload("res://Events/MafiaEvent.tscn")}
const mainEvent = preload("res://Events/MainPayment.tscn")
var shop
@onready var timer = get_node("Timer")

func _ready() -> void:
	shop = get_node("%Shop")
	spawn_event(randi_range(1,events.size()))

func stopTimer():
	timer.stop()

func _process(delta: float) -> void:
	get_node("Label").changeText(gracetime)
	if gracetime <= 0:
		acivateGrace()
	if spawntime <= 0:
		spawn_event(randi_range(1,events.size()))
		spawntime = 15

func _on_timer_timeout() -> void:
	for n in %Spawnpoint.get_children():
		print("hi")
		n.takeTime()
	gracetime -= 1
	spawntime -= 1

func spawn_event(CID):
	var new_event
	if(str(CID).is_valid_float()):
		new_event = events[CID].instantiate()
	else:
		new_event = CID.instantiate()
	new_event.position = %Spawnpoint.position
	%Spawnpoint.add_child(new_event)
	print(grace)
	if grace:
		new_event.changeGrace()
	
func acivateGrace():
	
	if grace:
		grace = false
		gracetime = 20
		get_parent().get_node("%ComponentTimer").wait_time = 0.05
		timer.wait_time = 1
		spawn_event(mainEvent)
	else:
		grace = true
		gracetime = 10
		timer.wait_time = 2
		get_parent().get_node("%ComponentTimer").wait_time = 0.1
	shop.toggelShowShop()
	curentEvent = %Spawnpoint.get_children()
	for event in curentEvent:
		event.changeGrace()
