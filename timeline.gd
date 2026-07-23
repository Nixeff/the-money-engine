extends Node2D

var time = 10
const event = preload("res://Events/Event.tscn")

func _ready() -> void:
	spawn_event()

func _process(delta: float) -> void:
	get_node("Label").changeText(time)
	if time <= 0:
		spawn_event()
		time = 10

func _on_timer_timeout() -> void:
	time -= 1

func spawn_event():
	var new_event = event.instantiate()
	new_event.position = %Spawnpoint.position
	%Spawnpoint.add_child(new_event)
	
func give_time():
	return time
