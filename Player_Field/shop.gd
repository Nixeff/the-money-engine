extends Node2D

var player

func _ready() -> void:
	player = get_node("%Player")	

func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	player.takeMoney(5)

func _on_button_2_pressed() -> void:
	player.takeMoney(10)

func _on_button_3_pressed() -> void:
	player.takeMoney(20)
