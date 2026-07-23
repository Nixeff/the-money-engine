extends Node2D

var time
var player
var takeMoney
var speed

func _process(delta: float) -> void:
	var direction = Vector2.LEFT
	position += direction * speed * delta
	if time <= 0:
		player.takeMoney(takeMoney)
		queue_free()
