extends Node2D

var time
var player
const speed = 100

func _ready() -> void:
	time = 5
	player = get_parent().get_parent().get_node("%Player")
	

func _process(delta: float) -> void:
	
	if time <= 0:
		player.takeMoney(5)
		queue_free()

func _on_event_timer_ready() -> void:
	%EventTimer.start()

func _on_event_timer_timeout() -> void:
	time -= 1
	
