extends Node2D

@onready var label = get_node("Label")
var alpha = 1
var Damount = 0

func _ready() -> void:
	position = Vector2(get_parent().position.x+16,get_parent().position.y)
	label.text = str(get_parent().getAmount())

func _process(delta: float) -> void:
	position.y = position.y-20*delta
	alpha -= alpha-0.01
	set_modulate(lerp(get_modulate(), Color(1,1,1,0), alpha))

func _on_timer_timeout() -> void:
	queue_free()
