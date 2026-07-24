extends Node2D

var gracetime = 10
var spawntime = 10
var curentEvent
var grace = true
const events = {1: preload("res://Events/take_money_event.tscn"), 2: preload("res://Events/mad_scientists_event.tscn"), 3: preload("res://Events/thief_event.tscn")}
var shop

func _ready() -> void:
	shop = get_node("%Shop")
	spawn_event(randi_range(1,3))
	

func _process(delta: float) -> void:
	get_node("Label").changeText(gracetime)
	if gracetime <= 0:
		acivateGrace()
	if spawntime <= 0:
		spawn_event(randi_range(1,3))
		spawntime = 10

func _on_timer_timeout() -> void:
	gracetime -= 1
	spawntime -= 1

func spawn_event(CID):
	var new_event = events[CID].instantiate()
	new_event.position = %Spawnpoint.position
	%Spawnpoint.add_child(new_event)
	if grace:
		new_event.changeGrace()
	
func acivateGrace():
	if grace:
		grace = false
		gracetime = 30
	else:
		grace = true
		gracetime = 10
	shop.toggelShowShop()
	curentEvent = %Spawnpoint.get_children()
	for event in curentEvent:
		event.changeGrace()
