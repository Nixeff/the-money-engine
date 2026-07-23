extends Node2D

var time
var interact
var speed

func _process(delta: float) -> void:
	var direction = Vector2.LEFT
	position += direction * speed * delta
	if time <= 0:
		effect()
		queue_free()

func effect():
	print("something")
