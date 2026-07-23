extends Node2D

var player
var Components

func _ready() -> void:
	player = get_node("%Player")	
	Components = get_node("%Components")

func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	player.takeMoney(5)
	Components.createComponent("Small")

func _on_button_2_pressed() -> void:
	player.takeMoney(10)
	Components.createComponent("Medium")

func _on_button_3_pressed() -> void:
	player.takeMoney(20)
	Components.createComponent("Large")
