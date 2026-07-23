extends Node2D

var time = 30
const event = preload("res://Event.tscn")

func _ready() -> void:
	spawn_event()

func _process(delta: float) -> void:
	get_node("Label").changeText(time)

func _on_timer_timeout() -> void:
	time -= 1

func spawn_event():
	var new_event = event.instantiate()
	new_event.position = %Spawnpoint.position
	%Spawnpoint.add_child(new_event)
	
func give_time():
	return time
