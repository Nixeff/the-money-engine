extends Node2D

var time = 10
const events = {1: preload("res://Events/take_money_event.tscn"), 2: preload("res://Events/spawn_small_comp_event.tscn")}

func _ready() -> void:
	spawn_event(2)

func _process(delta: float) -> void:
	get_node("Label").changeText(time)
	if time <= 0:
		spawn_event(randi_range(1,2))
		time = 10

func _on_timer_timeout() -> void:
	time -= 1

func spawn_event(CID):
	var new_event = events[CID].instantiate()
	new_event.position = %Spawnpoint.position
	%Spawnpoint.add_child(new_event)
	
func give_time():
	return time
